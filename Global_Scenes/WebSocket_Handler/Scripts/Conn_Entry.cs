using Godot;
using System;
using WebSocketSharp;

public partial class Conn_Entry : Node {
	[Signal]
	delegate void messageReceived();
	
	private string conn;
	private string connUrl;
	private WebSocket webSocket;
	
	public void ConnectTo(string pConn, string[] pArgs) {
		conn = pConn;
		string leaguePort = pArgs[0];
		string leagueAuthToken = pArgs[1];
		connUrl = pArgs[2];
		
		webSocket = new WebSocket("wss://127.0.0.1:" + leaguePort + "/", "wamp");
		webSocket.SetCredentials("riot", leagueAuthToken, true);
		webSocket.SslConfiguration.EnabledSslProtocols = System.Security.Authentication.SslProtocols.Tls12;
		webSocket.OnOpen += OnWebsocketOpen;
		webSocket.OnMessage += OnWebsocketMessage;
		webSocket.Connect();
	}

	public void CloseConnection() {
		webSocket.Close();
	}
	
	private void OnWebsocketOpen(object _sender, EventArgs _e) {
		webSocket.Send($"[5,\"{connUrl}\"]");
	}
	
	private void OnWebsocketMessage(object _sender, MessageEventArgs e) {
		var response = GD.Str2Var(e.Data);
		EmitSignal("MessageReceived", conn, response);
	}
}
