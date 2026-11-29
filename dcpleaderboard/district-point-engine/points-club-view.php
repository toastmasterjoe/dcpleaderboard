<?php 

class PointsClubView {

    public static function getDistrictClubPoints(int $club_id): array {
        $programmeYear = get_programme_year_start_and_end();
        global $wpdb;
        $rulesTable = $wpdb->prefix . 'points_rule';
        $triggersTable = $wpdb->prefix . 'points_rule_trigger';
        $ruleTriggers = $wpdb->get_results($wpdb->prepare("SELECT r.id, r.name, r.description, r.points, count(rt.point_rule_id) as trigger_count, COALESCE(COUNT(rt.point_rule_id) * r.points, 0) AS points_awarded  FROM  {$rulesTable} r left join {$triggersTable} rt on r.id = rt.point_rule_id AND rt.club_id=%d AND rt.created_date_time >= %s AND rt.created_date_time <= %s group by r.id", $club_id, $programmeYear['start_date'], $programmeYear['end_date']), OBJECT);
        return $ruleTriggers;
    }

}