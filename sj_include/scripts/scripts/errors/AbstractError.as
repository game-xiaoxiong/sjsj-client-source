package errors
{
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class AbstractError implements IError
   {
      
      private var m_errorID:int;
      
      public function AbstractError()
      {
         super();
         var _loc1_:* = getDefinitionByName(getQualifiedClassName(this));
         if(_loc1_ == AbstractError)
         {
            throw new SystemError(SystemError.SYS_ABSTRACT_CLASS);
         }
      }
      
      public function throwError() : void
      {
         throw new Error("Please override the function!");
      }
      
      public function get errorID() : int
      {
         return this.m_errorID;
      }
      
      public function set errorID(param1:int) : void
      {
         this.m_errorID = param1;
      }
   }
}

