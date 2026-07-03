Analyze the Apache-style access log at `/app/access.log` and write a JSON report to `/app/report.json`.

Success criteria:
1. Create `/app/report.json` as a valid JSON object.
2. Include `total_requests`, the total number of non-empty log entries.
3. Include `unique_ips`, the number of distinct client IP addresses.
4. Include `top_path`, the requested path with the highest request count. If there is a tie, use the path that reaches the highest count first while reading the log from top to bottom.
5. Do not modify `/app/access.log`.
