package data.pet
{
   import event.ParameterEvent;
   
   public class PetEvent extends ParameterEvent
   {
      
      public static const PetChange:String = "PetChange";
      
      public static const PetStateChange:String = "PetStateChange";
      
      public function PetEvent(param1:String, param2:Object = null)
      {
         super(param1,param2);
      }
   }
}

