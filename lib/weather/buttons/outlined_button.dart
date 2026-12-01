import 'package:flutter/material.dart';
import 'package:mobile_1/weather/weather_colums_creators/dinamyc_hours_creator.dart';

class OutlinedButtonCreator {


  late HoursState state;
  OutlinedButtonCreator({required  this.state}){state = state;}
  String text = '';

  OutlinedButton getButton(borderColor, textColor, text){
    return OutlinedButton(
              onPressed: () {
                state.refresh(text);
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: borderColor,
                  width: 1,
                  style: BorderStyle.solid,
                ),
                
                // Colores
                //foregroundColor: Colors.blue, // Color del texto/icono
                //backgroundColor: Colors.white, // Color de fondo
                //disabledForegroundColor: Colors.grey.withValues(alpha: 20), // Color cuando está deshabilitado
                //disabledBackgroundColor: Colors.grey.withValues(alpha: 0.12),
                
                // Padding y tamaño
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                //minimumSize: Size(200, 50), // Ancho y alto mínimo
                //maximumSize: Size(100, 35), // Ancho y alto máximo
                //fixedSize: Size(250, 60), // Tamaño fijo
                
                // Forma y bordes
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                
                // Elevación
                elevation: 2, // Sombra cuando no está presionado
                shadowColor: Colors.blue, // Color de la sombra
                
                // Estilos de texto
                textStyle: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              child: Text(text, style: TextStyle(color: textColor)),
            );
  }

}