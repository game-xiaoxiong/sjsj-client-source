package signal
{
   import flash.utils.Dictionary;
   
   public class NetData
   {
      
      public static var g_msgDic:Dictionary = new Dictionary();
      
      public function NetData()
      {
         super();
      }
      
      public static function register(param1:int, param2:Function) : void
      {
         if(Boolean(g_msgDic[param1]))
         {
            throw Error("错误:注册重复！");
         }
         g_msgDic[param1] = param2;
      }
   }
}

