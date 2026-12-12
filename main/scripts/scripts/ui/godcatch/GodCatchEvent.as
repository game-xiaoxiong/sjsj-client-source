package ui.godcatch
{
   import flash.events.Event;
   
   public class GodCatchEvent extends Event
   {
      
      public static const GodWeaponChange:String = "GodWeaponChange";
      
      private var m_data:Object;
      
      public function GodCatchEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         m_data = param2;
         super(param1,param3,param4);
      }
      
      public function get data() : Object
      {
         return m_data;
      }
   }
}

