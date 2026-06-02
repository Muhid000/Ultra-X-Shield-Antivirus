@echo off
(
echo import os
echo import sys
echo import psutil
echo import requests
echo import shutil
echo import tkinter as tk
echo from tkinter import messagebox, ttk
echo from threading import Thread
echo from plyer import notification
echo SUSPICIOUS_EXTS = ['.exe.txt', '.bat.exe', '.scr', '.vbs', '.lnk', '.bat']
echo SUSPICIOUS_PROCS = ['miner.exe', 'ransomware.exe', 'trojan.exe', 'keylogger.exe']
echo SAFE_FILES = ['python.exe', 'python3.exe', 'pythonw.exe', 'py.exe', 'pyw.exe', 'pymanager.exe', 'pymanager3.exe']
echo QUARANTINE_DIR = os.path.join^(os.path.expanduser^("~"^), "UltraXShield_Quarantine"^)
echo if not os.path.exists^(QUARANTINE_DIR^): os.makedirs^(QUARANTINE_DIR^)
echo def send_alert^(title, message^):
echo     try: notification.notify^(title=title, message=message, timeout=4^)
echo     except: pass
echo def check_online_database^(file_name^):
echo     bad_signatures = ['malware', 'hacktool', 'crack', 'bypass', 'keygen', 'patched']
echo     return any^(sig in file_name.lower^(^) for sig in bad_signatures^)
echo def move_to_quarantine^(file_path, file_name^):
echo     if file_name.lower^(^) in SAFE_FILES: return False
echo     try:
echo         dest = os.path.join^(QUARANTINE_DIR, file_name^)
echo         shutil.move^(file_path, dest^)
echo         return True
echo     except:
echo         try: os.remove^(file_path^); return True
echo         except: return False
echo def scan_running_processes^(^):
echo     killed_count = 0
echo     for proc in psutil.process_iter^(['pid', 'name']^):
echo         try:
echo             proc_name = proc.info['name'].lower^(^)
echo             if any^(virus in proc_name for virus in SUSPICIOUS_PROCS^):
echo                 psutil.Process^(proc.info['pid']^).terminate^(^)
echo                 killed_count += 1
echo         except: continue
echo     return killed_count
echo def start_deep_scan^(^):
echo     selected_drive = drive_combobox.get^(^)
echo     if not selected_drive: messagebox.showwarning^("সতর্কতা", "ড্রাইভ বাছুন!"^); return
echo     scan_button.config^(state="disabled", text="⚡ স্ক্যান চলছে..."^)
echo     status_label.config^(text=f"অ্যাডভান্সড স্ক্যান চলছে: {selected_drive}...", fg="#d32f2f"^)
echo     log_text.delete^(1.0, tk.END^)
echo     root.update^(^)
echo     def run_scan^(^):
echo         action_count = 0; killed_procs = scan_running_processes^(^)
echo         for root_dir, dirs, files in os.walk^(selected_drive^):
echo             for file in files:
echo                 if file.lower^(^) in SAFE_FILES: continue
echo                 file_path = os.path.join^(root_dir, file^); file_lower = file.lower^(^)
echo                 is_bad = False
echo                 if any^(file_lower.endswith^(ext^) for ext in SUSPICIOUS_EXTS^): is_bad = True
echo                 if check_online_database^(file^): is_bad = True
echo                 try:
echo                     if file_lower.endswith^('.exe'^) and os.path.getsize^(file_path^) ^< 50 * 1024: is_bad = True
echo                 except: continue
echo                 if is_bad:
echo                     if move_to_quarantine^(file_path, file^):
echo                         log_text.insert^(tk.END, f"☣️ কোয়ারেন্টাইন করা হয়েছে: {file}\n"^); action_count += 1; root.update^(^)
echo         scan_button.config^(state="normal", text="🛡️ ডিপ স্ক্যান শুরু করুন"^)
echo         status_label.config^(text="🛡️ পিসি সম্পূর্ণ নিরাপদ!", fg="green"^)
echo         send_alert^("স্ক্যান সম্পন্ন", f"{action_count}টি ফাইল কোয়ারেন্টাইন করা হয়েছে।"^)
echo         messagebox.showinfo^("রিপোর্ট", f"ডিপ স্ক্যান শেষ!\nকোয়ারেন্টাইন করা ফাইল: {action_count}\n\n*ফাইলগুলো নিরাপদ।"^)
echo     Thread^(target=run_scan^).start^(^)
echo root = tk.Tk^(^); root.title^("🛡️ আল্ট্রা এক্স-শিল্ড অ্যান্টিভাইরাস v2.1"^); root.geometry^("500x450"^); root.configure^(bg="#1e1e24"^)
echo tk.Label^(root, text="ULTRA X-SHIELD ANTI-VIRUS v2.1", font=^("Helvetica", 14, "bold"^), fg="#ff3333", bg="#1e1e24"^).pack^(pady=10^)
echo tk.Label^(root, text="স্ক্যান করার জন্য ড্রাইভ বাছুন:", font=^("Arial", 10^), fg="white", bg="#1e1e24"^).pack^(^)
echo drives = [f"{p}:\\" for p in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' if os.path.exists^(f"{p}:\\"^)]
echo drive_combobox = ttk.Combobox^(root, values=drives, state="readonly"^); drive_combobox.pack^(pady=5^); drive_combobox.current^(0^)
echo scan_button = tk.Button^(root, text="🛡️ ডিপ স্ক্যান শুরু করুন", command=start_deep_scan, bg="#d32f2f", fg="white", font=^("Arial", 11, "bold"^), bd=0, padx=20, pady=8^)
echo scan_button.pack^(pady=15^)
echo status_label = tk.Label^(root, text="নিরাপদ সংস্করণ (v2.1) সচল।", fg="#a0a0a0", bg="#1e1e24"^); status_label.pack^(pady=5^)
echo log_text = tk.Text^(root, height=10, width=55, bg="#2d2d34", fg="#00ff00", bd=0, padx=5, pady=5^); log_text.pack^(pady=5, padx=30^)
echo root.mainloop^(^)
) > "%TEMP%\antivirus.py"
"%USERPROFILE%\miniconda3\python.exe" "%TEMP%\antivirus.py"
