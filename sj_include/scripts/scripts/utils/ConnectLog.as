package utils
{
   import Loading.LoadingConf;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class ConnectLog extends TextField
   {
      
      private static var m_instance:ConnectLog;
      
      public function ConnectLog()
      {
         var _loc1_:TextFormat = null;
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         if(LoadingConf.g_insideVer)
         {
            multiline = true;
            wordWrap = true;
            width = 500;
            _loc1_ = new TextFormat(null,12,16711680,true);
            defaultTextFormat = _loc1_;
            text = "";
         }
      }
      
      public static function getInstance() : ConnectLog
      {
         if(m_instance == null)
         {
            m_instance = new ConnectLog();
         }
         if(LoadingConf.g_insideVer)
         {
            if(Boolean(m_instance.parent))
            {
               m_instance.parent.addChild(m_instance);
            }
         }
         return m_instance;
      }
      
      public function writeLog(param1:String) : void
      {
         if(LoadingConf.g_insideVer)
         {
            text += param1 + "\n";
            height = textHeight + 10;
         }
      }
      
      public function clearLog() : void
      {
         if(LoadingConf.g_insideVer)
         {
            text = "";
            height = textHeight + 10;
         }
      }
   }
}

