package config.groovy.backoffice.backoffice.trigger;

import java.sql.PreparedStatement;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import org.springframework.web.context.support.WebApplicationContextUtils;

import com.revenga.rits.front.openits.backoffice.groovy.AbstractBackOfficeTrigger;
import com.revenga.rits.front.openits.model.UserSessionUI;
import com.revenga.rits.front.openits.service.user.SessionService;

public class IncidentOperatorTrigger extends AbstractBackOfficeTrigger {

	public IncidentOperatorTrigger(org.apache.logging.log4j.Logger log) {
		super(log);
	}

	@Override
	public boolean onAfterInsert() throws Exception {
		fillOperatorInDatabase();
		return true;
	}

	@Override
	public boolean onAfterUpdate() throws Exception {
		fillOperatorInDatabase();
		return true;
	}

	private void fillOperatorInDatabase() throws Exception {
		Long incidentId = this.id;
		if (incidentId == null && this.newRow != null) {
			String rowId = getFieldValue(this.newRow, "id");
			if (rowId != null && !rowId.trim().isEmpty()) {
				incidentId = Long.valueOf(rowId.trim());
			}
		}
		if (incidentId == null) {
			return;
		}

		String operator = getCurrentSessionUser();
		if (operator == null) {
			return;
		}

		final String qry = String.format(
			"UPDATE %s.incidents SET operator = ? " +
			"WHERE id = ? AND NULLIF(BTRIM(operator), '') IS NULL",
			this.backOffice.getSchema()
		);

		PreparedStatement stmt = this.conn.prepareStatement(qry);
		try {
			stmt.setString(1, operator);
			stmt.setLong(2, incidentId);
			if (stmt.executeUpdate() == 1 && this.newRow != null) {
				setFieldValue(this.newRow, "operator", operator);
			}
		}
		finally {
			stmt.close();
		}
	}

	private String getCurrentSessionUser() {
		RequestAttributes attributes = RequestContextHolder.getRequestAttributes();
		if (!(attributes instanceof ServletRequestAttributes)) {
			return null;
		}

		HttpServletRequest request = ((ServletRequestAttributes) attributes).getRequest();
		HttpSession httpSession = request.getSession(false);
		if (httpSession == null) {
			return null;
		}

		SessionService sessionService = WebApplicationContextUtils
			.getRequiredWebApplicationContext(request.getServletContext())
			.getBean(SessionService.class);
		UserSessionUI userSession = sessionService.getSession(httpSession.getId());

		if (userSession == null
				|| !UserSessionUI.AUTHORIZED.equals(userSession.getAccess())
				|| userSession.getUser() == null) {
			return null;
		}

		Object userName = userSession.getUser().get(UserSessionUI.USER_FIELD_USER);
		if (userName == null || userName.toString().trim().isEmpty()) {
			return null;
		}

		return userName.toString();
	}
}
