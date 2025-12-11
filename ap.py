import requests
import json

url = "https://mayfair-deals-extractor.onrender.com/extract-product"
data = {"url": "https://www.noon.com/uae-en/logitech-m170-wireless-usb-mouse-2-4ghz-wireless-technology-optical-tracking-up-to-10m-wireless-range-grey-black/N12411334A/p/?o=ff2c701333fb516d&shareId=249b5700-0b54-4727-b740-ed6a879619db"}

print("Testing API endpoint...")
print(f"URL: {url}")
print(f"Sending request...\n")

try:
    response = requests.post(url, json=data, timeout=120)
    
    print(f"Status Code: {response.status_code}")
    print(f"Response Headers: {response.headers}")
    print(f"Response Text: {response.text}\n")
    
    if response.status_code == 200:
        result = response.json()
        print("✅ Success! Product Information:")
        print(json.dumps(result, indent=2))
    else:
        print(f"❌ Error: HTTP {response.status_code}")
        print(f"Response: {response.text}")
        
except requests.exceptions.Timeout:
    print("❌ Error: Request timed out (API took too long)")
except requests.exceptions.ConnectionError:
    print("❌ Error: Cannot connect to API - check if Render service is running")
except json.JSONDecodeError as e:
    print(f"❌ Error: Invalid JSON response - {e}")
except Exception as e:
    print(f"❌ Error: {type(e).__name__} - {e}")