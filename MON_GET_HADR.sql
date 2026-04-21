------------------------------------------------------------------
-- §141_00_00 MON_GET_HADR: table function Returns HADR monitoring information
------------------------------------------------------------------
-- HADR_ROLE	VARCHAR(13)	hadr_role - HADR Role monitor element
-- REPLAY_TYPE	VARCHAR(9)	replay_type - HADR replication type monitor element
-- HADR_SYNCMODE	VARCHAR(10)	hadr_syncmode - HADR Synchronization Mode monitor element
-- STANDBY_ID	SMALLINT	standby_id - Standby ID monitor element
-- LOG_STREAM_ID	INTEGER	log_stream_id - Log stream ID monitor element
-- HADR_STATE	VARCHAR(23)	hadr_state - HADR State monitor element
-- HADR_FLAGS	VARCHAR(512)	hadr_flags - HADR flags monitor element
-- PRIMARY_MEMBER_HOST	VARCHAR(255)	primary_member_host - Primary member host monitor element
-- PRIMARY_INSTANCE	VARCHAR(128)	primary_instance - Primary instance monitor element
-- PRIMARY_MEMBER	SMALLINT	primary_member - Primary member monitor element
-- STANDBY_MEMBER_HOST	VARCHAR(255)	standby_member_host - Standby member hostname monitor element
-- STANDBY_INSTANCE	VARCHAR(128)	standby_instance - Standby instance monitor element
-- STANDBY_MEMBER	SMALLINT	standby_member - Standby member monitor element
-- HADR_CONNECT_STATUS	VARCHAR(12)	hadr_connect_status - HADR Connection Status monitor element
-- HADR_CONNECT_STATUS_TIME	TIMESTAMP	hadr_connect_status_time - HADR connect status time monitor element
-- HEARTBEAT_INTERVAL	BIGINT	heartbeat_interval - Heartbeat interval monitor element
-- HADR_TIMEOUT	BIGINT	hadr_timeout - HADR Timeout monitor element
-- TIME_SINCE_LAST_RECV	BIGINT	time_since_last_recv - Time since last message received monitor element
-- PEER_WAIT_LIMIT	BIGINT	peer_wait_limit - Peer wait limit monitor element
-- LOG_HADR_WAIT_CUR	BIGINT	log_hadr_wait_cur - Current logger wait time monitor element
-- LOG_HADR_WAIT_TIME	BIGINT	log_hadr_wait_time - Total logger wait time monitor element
-- LOG_HADR_WAITS_TOTAL	BIGINT	log_hadr_waits_total - Total logger wait events monitor element
-- SOCK_SEND_BUF_REQUESTED	BIGINT	sock_send_buf_requested - Requested socket send buffer size monitor element
-- SOCK_SEND_BUF_ACTUAL	BIGINT	sock_send_buf_actual - Actual socket send buffer size monitor element
-- SOCK_RECV_BUF_REQUESTED	BIGINT	sock_recv_buf_requested - Requested socket receive buffer size monitor element
-- SOCK_RECV_BUF_ACTUAL	BIGINT	sock_recv_buf_actual - Actual socket receive buffer size monitor element
-- PRIMARY_LOG_FILE	VARCHAR(12)	primary_log_file - Primary log file monitor element
-- PRIMARY_LOG_PAGE	BIGINT	primary_log_page - Primary log page monitor element
-- PRIMARY_LOG_POS	BIGINT	primary_log_pos - Primary log position monitor element
-- PRIMARY_LOG_TIME	TIMESTAMP	primary_log_time - Primary log time monitor element
-- STANDBY_LOG_FILE	VARCHAR(12)	standby_log_file - Standby log file monitor element
-- STANDBY_LOG_PAGE	BIGINT	standby_log_page - Standby log page monitor element
-- STANDBY_LOG_POS	BIGINT	standby_log_pos - Standby log position monitor element
-- STANDBY_LOG_TIME	TIMESTAMP	standby_log_time - Standby log time monitor element
-- HADR_LOG_GAP	BIGINT	hadr_log_gap - HADR Log Gap monitor element
-- STANDBY_REPLAY_LOG_FILE	VARCHAR(12)	standby_replay_log_file - Standby replay log file monitor element
-- STANDBY_REPLAY_LOG_PAGE	BIGINT	standby_replay_log_page - Standby replay log page monitor element
-- STANDBY_REPLAY_LOG_POS	BIGINT	standby_replay_log_pos - Standby replay log position monitor element
-- STANDBY_REPLAY_LOG_TIME	TIMESTAMP	standby_replay_log_time - Standby replay log time monitor element
-- STANDBY_RECV_REPLAY_GAP	BIGINT	standby_recv_replay_gap - Standby receive replay gap monitor element
-- STANDBY_REPLAY_DELAY	BIGINT	standby_replay_delay - Standby replay delay monitor element
-- STANDBY_RECV_BUF_SIZE	BIGINT	standby_recv_buf_size - Standby receive buffer size monitor element
-- STANDBY_RECV_BUF_PERCENT	DOUBLE	standby_recv_buf_percent - Standby receive buffer percentage monitor element
-- STANDBY_SPOOL_LIMIT	BIGINT	standby_spool_limit - Standby spool limit monitor element
-- STANDBY_SPOOL_PERCENT	DOUBLE	standby_spool_percent - Standby spool percentage monitor element
-- PEER_WINDOW	BIGINT	peer_window - Peer window monitor element
-- PEER_WINDOW_END	TIMESTAMP	peer_window_end - Peer window end
-- TAKEOVER_APP_REMAINING_PRIMARY	BIGINT	takeover_app_remaining_primary - Applications remaining on primary monitor element
-- TAKEOVER_APP_REMAINING_STANDBY	BIGINT	takeover_app_remaining_standby - Applications remaining on standby monitor element
-- READS_ON_STANDBY_ENABLED	CHAR(1)	reads_on_standby_enabled - reads on standby enabled monitor element
-- STANDBY_REPLAY_ONLY_WINDOW_ACTIVE	CHAR(1)	standby_replay_only_window_active - Standby replay only window active monitor element
-- STANDBY_REPLAY_ONLY_WINDOW_START	TIMESTAMP	standby_replay_only_window_start - Replay only window start time monitor element
-- STANDBY_REPLAY_ONLY_WINDOW_TRAN_COUNT	BIGINT	standby_replay_only_window_tran_count - Replay only window transactions monitor element
-- HEARTBEAT_MISSED	INTEGER	heartbeat_missed - Heartbeats missed monitor element
-- HEARTBEAT_EXPECTED	INTEGER	heartbeat_expected - Heartbeats expected monitor element
-- STANDBY_ERROR_TIME	TIMESTAMP	standby_error_time - Standby error time monitor element
------------------------------------------------------------------
SELECT 
 HADR_ROLE
,REPLAY_TYPE
,HADR_SYNCMODE
,STANDBY_ID
,LOG_STREAM_ID
,HADR_STATE
,HADR_FLAGS
,PRIMARY_MEMBER_HOST
,PRIMARY_INSTANCE
,PRIMARY_MEMBER
,STANDBY_MEMBER_HOST
,STANDBY_INSTANCE
,STANDBY_MEMBER
,HADR_CONNECT_STATUS
,HADR_CONNECT_STATUS_TIME
,HEARTBEAT_INTERVAL
,HADR_TIMEOUT
,TIME_SINCE_LAST_RECV
,PEER_WAIT_LIMIT
,LOG_HADR_WAIT_CUR
,LOG_HADR_WAIT_TIME
,LOG_HADR_WAITS_TOTAL
,SOCK_SEND_BUF_REQUESTED
,SOCK_SEND_BUF_ACTUAL
,SOCK_RECV_BUF_REQUESTED
,SOCK_RECV_BUF_ACTUAL
,PRIMARY_LOG_FILE
,PRIMARY_LOG_PAGE
,PRIMARY_LOG_POS
,PRIMARY_LOG_TIME
,STANDBY_LOG_FILE
,STANDBY_LOG_PAGE
,STANDBY_LOG_POS
,STANDBY_LOG_TIME
,HADR_LOG_GAP
,STANDBY_REPLAY_LOG_FILE
,STANDBY_REPLAY_LOG_PAGE
,STANDBY_REPLAY_LOG_POS
,STANDBY_REPLAY_LOG_TIME
,STANDBY_RECV_REPLAY_GAP
,STANDBY_REPLAY_DELAY
,STANDBY_RECV_BUF_SIZE
,STANDBY_RECV_BUF_PERCENT
,STANDBY_SPOOL_LIMIT
,STANDBY_SPOOL_PERCENT
,PEER_WINDOW
,PEER_WINDOW_END
,TAKEOVER_APP_REMAINING_PRIMARY
,TAKEOVER_APP_REMAINING_STANDBY
,READS_ON_STANDBY_ENABLED
,STANDBY_REPLAY_ONLY_WINDOW_ACTIVE
,STANDBY_REPLAY_ONLY_WINDOW_START
,STANDBY_REPLAY_ONLY_WINDOW_TRAN_COUNT
,HEARTBEAT_MISSED
,HEARTBEAT_EXPECTED
,STANDBY_ERROR_TIME
from table(MON_GET_HADR(NULL));

SELECT 
 HADR_ROLE
,STANDBY_ID
,HADR_STATE
,HADR_SYNCMODE
,varchar(PRIMARY_MEMBER_HOST ,20) as PRIMARY_MEMBER_HOST
,varchar(STANDBY_MEMBER_HOST ,20) as STANDBY_MEMBER_HOST 
from table(MON_GET_HADR(NULL));
