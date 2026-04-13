-- schema.sql
-- Create table if it doesn't exist
CREATE TABLE IF NOT EXISTS sensordata (
    deviceid TEXT NOT NULL,
    avg_temp DOUBLE PRECISION,
    avg_humidity DOUBLE PRECISION,
    window_end TIMESTAMPTZ NOT NULL
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_sensordata_window_end ON sensordata (window_end);
CREATE INDEX IF NOT EXISTS idx_sensordata_device_window ON sensordata (deviceid, window_end);

-- Create a view for latest readings per device
CREATE OR REPLACE VIEW latest_sensor_readings AS
SELECT DISTINCT ON (deviceid) 
    deviceid,
    avg_temp,
    avg_humidity,
    window_end
FROM sensordata
ORDER BY deviceid, window_end DESC;

-- Add table comment
COMMENT ON TABLE sensordata IS 'Sensor data aggregated from IoT devices';
COMMENT ON COLUMN sensordata.deviceid IS 'Device identifier';
COMMENT ON COLUMN sensordata.avg_temp IS 'Average temperature in Celsius';
COMMENT ON COLUMN sensordata.avg_humidity IS 'Average humidity percentage';
COMMENT ON COLUMN sensordata.window_end IS 'End time of the aggregation window';