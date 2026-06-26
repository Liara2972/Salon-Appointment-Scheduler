#!/bin/bash
echo -e "\n~~~~~ MY SALON ~~~~~\n"
PSQL="psql -X --username=freecodecamp --dbname=salon --no-align --tuples-only -c"

MENU_PRINCIPAL(){
  
  echo -e "Welcome to My Salon, how can I help you?\n"
  VERIF_CHOICE
  
  }

  VERIF_CHOICE(){
    echo -e "1) cut \n2) color\n3) perm\n4) style\n5) trim"
    read SERVICE_ID_SELECTED
  #echo $SERVICE_ID_SELECTED
  SERVICE_NAME=$($PSQL "SELECT name FROM services where service_id=$SERVICE_ID_SELECTED")
  #echo  $SERVICE_NAME
  SERVICE_VERIF=$($PSQL "SELECT service_id FROM services WHERE service_id=$SERVICE_ID_SELECTED")
  if [[ -z $SERVICE_VERIF ]]
    then echo -e "\nI could not find that service. What would you like today?"
        VERIF_CHOICE
    else CUSTOMER_VERIF
  fi
  
  }
  
CUSTOMER_VERIF(){
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'") 

  if [[ -z $CUSTOMER_ID ]]
    then
      echo -e "\nI don't have a record for that phone number, what's your name?"
      read CUSTOMER_NAME
      #echo $CUSTOMER_NAME
      $PSQL "INSERT INTO customers (name, phone) VALUES ('$CUSTOMER_NAME', '$CUSTOMER_PHONE')"
      CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'") 
  else 
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
       
  fi
    APPOINTMENT_TIME
}
  
  


APPOINTMENT_TIME(){
  echo -e "\nWhat time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
  read SERVICE_TIME

  $PSQL "INSERT INTO appointments (time, customer_id, service_id) VALUES ('$SERVICE_TIME', $CUSTOMER_ID, $SERVICE_ID_SELECTED)"

  echo -e "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
}



MENU_PRINCIPAL