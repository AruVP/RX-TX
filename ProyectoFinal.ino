void setup() {
  Serial.begin(9600); 
  pinMode(13, OUTPUT); 

}
unsigned long tiempoAnterior = 0;
bool enviar = false; 

int     ValorDigital;
float   TempCen;

void loop() {
 if (Serial.available() > 0) {   // ¿Hay un dato recibido?
    
    char dato = Serial.read();    // Lee el carácter
    //ENCIENDE EL LED O LO APAGA
    if (dato == 'L') {
     digitalWrite(13, !digitalRead(13));
    }

    //SI LLEGA I (INICIA) INICIA LA TRANSMISION DEL SENSOR
    if (dato == 'I') {       // Iniciar transmisión
      enviar = true;

    }
    //SI LLEGA S (STOP) PARA LA TRANSMISION DEL SENSOR
    if (dato == 'S') {       // Detener transmisión
      enviar = false;

    }

 }


  if (enviar) {
    unsigned long ahora = millis();
    if (ahora - tiempoAnterior >= 1500) {  // 1500 ms
     ValorDigital=analogRead(A0);
     TempCen=ValorDigital*0.488;
     Serial.println(TempCen);
     delay(1000);
    }
  }
}

