package errors
{
   public class ApplyError extends AbstractError
   {
      
      private static const PACKAGE_STR:String = "errors.ErrorWay";
      
      public static const LOGIN_NAME:int = 1;
      
      public static const APPLY_RENDER_DELAY:int = 1306;
      
      private var m_complementStr:String;
      
      public function ApplyError(param1:int, param2:String = null)
      {
         super();
         this.errorID = param1;
         this.m_complementStr = param2;
      }
      
      override public function throwError() : void
      {
         if(!this.m_complementStr || this.m_complementStr == "")
         {
            this.m_complementStr = "未配置的错误类型！";
         }
         throw new Error("ApplyError: 错误ID：" + errorID + " 错误内容：" + this.m_complementStr);
      }
   }
}

