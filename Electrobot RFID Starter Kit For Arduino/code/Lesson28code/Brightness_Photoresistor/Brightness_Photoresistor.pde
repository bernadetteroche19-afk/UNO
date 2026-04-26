/******************************************************************************
File name:   Brightness_Photoresistor.pde
Description: Arduino and processing interactive
             Phototresistor control the brightness of the photo
Website: www.electrobot.co.in
E-mail: info@alphashope.com
Author: Tom
Date: 2015/05/02 
********************************************************************************/ 
import processing.serial.*;//Load the serial library

Serial myPort; //Create a new serial port
PImage picture;//Create a new image
int val=0;     //Receiving port read data
 
void setup(){
  size(408,615);//Defines the dimension of the display window in units of pixels
  background(0);//sets the color used for the background of the Processing window
  picture = loadImage("Lovely dog.jpg");//Load the 'Lovely dog' picture
  // Open the serial port and set the baud rate to 9600
  // This experiment arduino board is connected to COM26, here please
  myPort = new Serial(this,"COM26",9600);
}

void draw(){
  if(myPort.available() > 0){
    val = myPort.read();//Received Arduino UNO data
   
    tint(val);//Sets the fill value(val) for displaying images 
    image(picture,0,0);//Display the 'Lovely dog' picture
  }
}