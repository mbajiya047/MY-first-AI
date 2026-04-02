#!/usr/bin/env python3
"""Test script for OP Assistant backend"""

import json
import socket
import time

def test_backend():
    """Test the backend with sample commands"""
    
    test_commands = [
        {"user_input": "Call mom", "expected_action": "make_call"},
        {"user_input": "Send a text message", "expected_action": "send_sms"},
        {"user_input": "Open Instagram", "expected_action": "open_app"},
        {"user_input": "Set an alarm for 7 AM", "expected_action": "set_alarm"},
    ]
    
    for i, test in enumerate(test_commands, 1):
        try:
            # Connect to backend
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.connect(('localhost', 8765))
            sock.settimeout(2)
            
            # Prepare request
            request = {
                'command': 'process_voice_input',
                'user_input': test['user_input'],
                'user_profile': 'default',
                'context': {'location': 'home', 'time': int(time.time())}
            }
            
            # Send request
            sock.send(json.dumps(request).encode())
            
            # Receive response
            response_data = sock.recv(4096).decode()
            result = json.loads(response_data)
            
            # Display result
            print(f"\n[Test {i}] Command: '{test['user_input']}'")
            print(f"  Action: {result.get('action', 'ERROR')}")
            print(f"  Response: {result.get('response_text', 'NO RESPONSE')}")
            print(f"  Confidence: {result.get('confidence', 0.0):.2f}")
            
            sock.close()
            
        except Exception as e:
            print(f"\n[Test {i}] ERROR: {e}")
            print(f"  Command: '{test['user_input']}'")
    
    print("\n✅ Backend test complete!")

if __name__ == "__main__":
    test_backend()
