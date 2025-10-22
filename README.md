# mobile_somativa

A new Flutter project.
# Mobile Somativa - Castello

## Descrição
App Flutter de registro de ponto usando **geolocalização** e **biometria**.  
Permite registrar ponto quando estiver até **100 metros** do local de trabalho, com autenticação por **email/NIF e senha** ou **biometria**.

## Funcionalidades
- Login e cadastro de usuário via Firebase Auth  
- Autenticação biométrica (opcional)  
- Registro de ponto com data, hora e localização  
- Consulta do último registro de ponto  
- Integração com Firebase Firestore para armazenamento  

## Estrutura de Pastas

lib/
├── controllers/
│ ├── auth_controller.dart
│ └── time_entry_controller.dart
├── models/
│ ├── user_model.dart
│ ├── time_entry.dart
│ └── result.dart
├── services/
│ ├── auth_service.dart
│ ├── biometric_service.dart
│ └── location_service.dart
├── views/
│ └── login_view.dart
├── main.dart
└── firebase_options.dart

markdown
Copiar código

## Pré-requisitos
- Flutter >= 3.0  
- Android Studio ou VS Code  
- Firebase configurado para o projeto (Auth e Firestore)  

## Instalação

1. Clone o projeto
```bash
git clone <seu-repositorio>
cd mobile_somativa
Instale dependências

bash
Copiar código
flutter pub get
Adicione as permissões no AndroidManifest.xml

xml
Copiar código
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
Rode o app

bash
Copiar código
flutter run
Observações
Configure o Firebase com google-services.json e firebase_options.dart.

O app usa Geolocator para verificar se está dentro da área de trabalho.

O registro de ponto só funciona se estiver dentro do raio permitido (100m).

Contato
Email: gulitti18@gmail.com