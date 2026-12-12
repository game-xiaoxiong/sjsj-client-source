package control.events
{
   import flash.events.Event;
   
   public final class DataRoleEvent extends Event
   {
      
      public static var CHANGE_ACTION:String = "change";
      
      public static var CHANGE_SUIT_SOUL:String = "changeSuitSoul";
      
      public static var CHANGE_SUIT_BODY:String = "changeSuitBody";
      
      public static var CHANGE_SUIT_WEAPON:String = "changeSuitWeapon";
      
      public static var CHANGE_SUIT_DEITY_WEAPON:String = "changeSuitDeityWeapon";
      
      public static var CHANGE_SUIT_HEAD:String = "changeSuitHead";
      
      public static var CHANGE_SUIT_BACK:String = "changeSuitBack";
      
      public static var CHANGE_SUIT_SHOES:String = "changeSuitShoes";
      
      public static var CHANGE_SUIT_FACE:String = "changeSuitFace";
      
      public static var CHANGE_SUIT_TROUSERS:String = "changeSuitTrousers";
      
      public static var CHANGE_SUIT_BACKGROUND:String = "changeSuitBackground";
      
      public static var CHANGE_REMOVE_ELEMENT:String = "change_remove_element";
      
      public static var CHANGE_ADD_ELEMENT:String = "change_add_element";
      
      public static var CHANGE_SUIT_SOULBACKGROUNG:String = "changeSuitSoulBackground";
      
      public static var CHANGE_SOUL:String = "changeSoul";
      
      public static var CHANGE_MODEL:String = "changeModel";
      
      public static var CHANGE_SOUL_MASK:String = "changeSoulMask";
      
      public static var CHANGE_NATION:String = "CHANGE_NATION";
      
      public static var CHANGE_HP:String = "CHANGE_HP";
      
      public static var CHANGE_ACTION_RUN:String = "CHANGE_ACTION_RUN";
      
      public static var CHANGE_ACTION_STOP_RUN:String = "CHANGE_ACTION_STOP_RUN";
      
      public static const CHANGE_PKKING_DAN:String = "CHANGE_PKKING_DAN";
      
      public function DataRoleEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

