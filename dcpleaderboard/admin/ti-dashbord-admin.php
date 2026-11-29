<?php

require_once plugin_dir_path( __FILE__ ) . '../district-point-engine/point-rule-triggers.php'; 

function dashboard_clean_old_triggers(){
    return PointRuleTriggers::deleteAllOldTriggers();
}
?>