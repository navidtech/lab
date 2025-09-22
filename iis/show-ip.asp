<%
' show-ip.asp - Classic ASP: display client IP and forwarded header if present
' Usage: Place in IIS web root and access via browser C:\inetpub\wwwroot\lab\show-ip.asp
' Note: This script does not require any special permissions

Function GetClientIP()
    Dim ip, xff
    xff = Request.ServerVariables("HTTP_X_FORWARDED_FOR")
    If Len(Trim(xff)) > 0 Then
        ' X-Forwarded-For may contain a comma list; take first
        ip = Split(xff, ",")(0)
    Else
        ip = Request.ServerVariables("REMOTE_ADDR")
    End If
    GetClientIP = Trim(ip)
End Function

Dim clientIP
clientIP = GetClientIP()

Response.ContentType = "text/html"
%>
<!doctype html>
<html>
<head><meta charset="utf-8"><title>Client IP</title></head>
<body>
  <h1>Client IP Info</h1>
  <p><strong>Detected IP:</strong> <code><%= Server.HTMLEncode(clientIP) %></code></p>
  <h3>All relevant server variables</h3>
  <pre>
REMOTE_ADDR: <%= Server.HTMLEncode(Request.ServerVariables("REMOTE_ADDR")) %>
HTTP_X_FORWARDED_FOR: <%= Server.HTMLEncode(Request.ServerVariables("HTTP_X_FORWARDED_FOR")) %>
HTTP_CLIENT_IP: <%= Server.HTMLEncode(Request.ServerVariables("HTTP_CLIENT_IP")) %>
  </pre>
</body>
</html>