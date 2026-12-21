import com.revenga.rits.back.data.core.model.Transit;
import com.revenga.rits.back.data.core.model.TransitLog.TransitLogLevel;
import com.revenga.rits.back.data.core.model.TransitTypeStateTransition;
import com.revenga.rits.back.transit.manager.service.EntitiesManager;

class clearDossierCode {

	org.apache.logging.log4j.Logger log

	clearDossierCode(org.apache.logging.log4j.Logger log) {

		this.log = log;
	}

	boolean onBeforeChangeTransitState(Transit transit, TransitTypeStateTransition transitTypeStateTransition) {

		return true;
	}

	boolean onAfterChangeTransitState(Transit transit, TransitTypeStateTransition transitTypeStateTransition) {

		if (transit != null && transit.getDossierCode() != null && !transit.getDossierCode().trim().isEmpty()) {

			String previousDossierCode = transit.getDossierCode();

			log.info("Clearing dossierCode {} for transit {}", previousDossierCode, transit.getId());
			transit.setDossierCode(null);
			EntitiesManager.getInstance().updateTransit(transit);
			EntitiesManager.getInstance().addTransitLog(transit, TransitLogLevel.INFO, transit.getAssignedUserId(),
					"DossierCode anterior blanqueado para reenvío: " + previousDossierCode);
		}

		return true;
	}
}

