package errors
{
   public class SystemError extends AbstractError
   {
      
      public static const SYS_MAP_GET_XML:int = 9000;
      
      public static const SYS_ABSTRACT_CLASS:int = 9001;
      
      public static const SYS_ARGUMENT_ERROR:int = 9002;
      
      public static const SYS_SINGLE_CLASS:int = 9003;
      
      private var m_complementStr:String;
      
      public function SystemError(param1:int, param2:String = null)
      {
         super();
         this.errorID = param1;
         this.m_complementStr = param2;
      }
      
      override public function throwError() : void
      {
         var _loc1_:String = null;
         switch(this.errorID)
         {
            case SYS_ABSTRACT_CLASS:
               _loc1_ = "The class is abstract class";
               break;
            case SYS_MAP_GET_XML:
               _loc1_ = "The map get not a XML cfg!";
               break;
            case SYS_SINGLE_CLASS:
               _loc1_ = "The Class is single model!";
            default:
               _loc1_ = "other!";
         }
         throw new Error("SystemError:" + _loc1_ + this.m_complementStr);
      }
   }
}

