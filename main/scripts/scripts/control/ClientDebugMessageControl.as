package control
{
   import control.buff.IBuffContainer;
   import control.hurt.HurtActControl;
   import data.GameData;
   import data.PlayerData;
   import ui.log.LogManager;
   
   public class ClientDebugMessageControl
   {
      
      public static var g_instance:ClientDebugMessageControl;
      
      public function ClientDebugMessageControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : ClientDebugMessageControl
      {
         if(g_instance == null)
         {
            g_instance = new ClientDebugMessageControl();
         }
         return g_instance;
      }
      
      public function doClientCommand(param1:String) : void
      {
         var _loc2_:String = param1;
         if("logmebuff" === _loc2_)
         {
            this.logCurrentMeBuffs();
         }
      }
      
      public function logCurrentMeBuffs() : void
      {
         var _loc2_:PlayerData = GameData.me;
         var _loc1_:IBuffContainer = _loc2_.buffContainer;
         if(_loc1_ == null)
         {
            LogManager.logTrace("Me BufferContainer is NULL");
         }
         else
         {
            LogManager.logTrace(_loc1_);
         }
         LogManager.logTrace("me is hurting?" + HurtActControl.getInstance().isHurting(_loc2_));
      }
   }
}

