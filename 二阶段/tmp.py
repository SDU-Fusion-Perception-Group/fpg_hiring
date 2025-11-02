import datetime

# List of people with their names, IDs, and phone numbers
people = [
    ("潘思威", "202400800567", "15951471501"),
    ("张毅", "202400800661", "18881469972"),
    ("杜欣芮", "202400800575", "17606271474"),
    ("张海琳", "202400800586", "17662763690"),
    ("张怿欣", "202400800574", "13813873460"),
    ("宋博文", "202400800135", "13515558340"),
    ("刘洋", "202400800690", "18265882290"),
]

# Start time
start_time = datetime.datetime.strptime("19:30", "%H:%M")

# Print schedule and message for each person
for i, (name, ID, phone) in enumerate(people):
    time_slot = start_time + datetime.timedelta(minutes=15 * i)
    formatted_time = time_slot.strftime("%H:%M:%S")
    message = f"{name}同学您好，请今日{formatted_time}到达面试地点，您的面试被安排在此时段附近开始。"
    print(f"{formatted_time} - {name}, {ID}, {phone}")
    print("短信内容::", message)
    print()
