import boto3
from botocore.exceptions import NoCredentialsError, PartialCredentialsError

print("=== Проверка облачных сервисов AWS через Boto3 ===")

# 1. Создаем клиент для S3 (хранилище файлов)
# (Мы используем регион us-east-1, так как это дефолтный регион AWS)
try:
    s3_client = boto3.client('s3', region_name='us-east-1')
    
    # Пытаемся получить список бакетов (папок в облаке)
    print("\n-> Пытаемся получить список S3 бакетов...")
    response = s3_client.list_buckets()
    
    print(f"✅ Успешно! У вас {len(response['Buckets'])} бакетов.")
    for bucket in response['Buckets']:
        print(f" - {bucket['Name']}")

except NoCredentialsError:
    print("\n❌ Ошибка: Нет учетных данных AWS (Access Key).")
    print("   Это нормально для лабораторной работы, так как у нас нет реального аккаунта AWS.")
    print("   В реальном проекте мы бы использовали переменные окружения:")
    print("   export AWS_ACCESS_KEY_ID='ваш_ключ'")
    print("   export AWS_SECRET_ACCESS_KEY='ваш_секрет'")

except PartialCredentialsError:
    print("\n❌ Ошибка: Учетные данные неполные.")

except Exception as e:
    print(f"\n❌ Произошла ошибка: {e}")

# 2. Демонстрация того, как создать виртуальную машину (EC2)
# (Мы не будем ее создавать, просто покажем код, чтобы понять логику)
print("\n=== Пример кода для создания EC2 (Виртуальной машины) ===")
print("""
ec2_client = boto3.client('ec2', region_name='us-east-1')

# Создаем инстанс
response = ec2_client.run_instances(
    ImageId='ami-12345678',       # ID образа ОС (например, Ubuntu)
    InstanceType='t2.micro',      # Тип инстанса (1 vCPU, 1 ГБ RAM)
    MinCount=1,
    MaxCount=1,
    KeyName='my-key'              # SSH-ключ для доступа
)

instance_id = response['Instances'][0]['InstanceId']
print(f"Создана виртуальная машина с ID: {instance_id}")
""")