package control
{
   import cfg.staticCFG;
   import control.gp.GPControl;
   import control.net.NetGameControl;
   import control.skill.SkillBehaviac;
   import data.GameData;
   import flash.external.ExternalInterface;
   import func.mission.MissionModule;
   import func.nation.UnitedNationsModule;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   
   public class LogoutTipManager
   {
      
      public function LogoutTipManager()
      {
         super();
      }
      
      public static function Init() : void
      {
         SetupCallbacks();
      }
      
      public static function SetupCallbacks() : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         ExternalInterface.addCallback("GetLogoutTip",GetLogoutTip);
         ExternalInterface.call("setLogoutTipCallbackReady");
      }
      
      public static function BehaviacSjsj2As(param1:String) : int
      {
         return SkillBehaviac.onHandlerStringFunction(param1);
      }
      
      public static function GetLogoutTip() : String
      {
         if(staticCFG.preventLogoutTip)
         {
            return "";
         }
         if(!NetGameControl.getInstance().isLink())
         {
            return "";
         }
         var _loc1_:String = "";
         _loc1_ += getUnfinishedTask();
         if(UnitedNationsModule.getInstance().priData[1] == 0)
         {
            _loc1_ += "\n  ★ 加入国家联盟，为国效力";
         }
         else if(UnitedNationsModule.getInstance().priData[5] > 0)
         {
            _loc1_ += "\n  ★ 完成国家任务，进行富国捐献，可抽奖";
         }
         _loc1_ += getTigerMachine();
         _loc1_ += getGPReward();
         if(_loc1_ != "")
         {
            _loc1_ = "亲，再玩一会儿，你马上可以：\n" + _loc1_;
         }
         return _loc1_;
      }
      
      private static function getUnfinishedTask() : String
      {
         var _loc1_:int = MissionModule.getInstance().stateData.getUnfinishTaskCount();
         if(_loc1_ > 0)
         {
            return "\n  ★ 完成主线任务，获取奖励";
         }
         return "";
      }
      
      private static function getTigerMachine() : String
      {
         var _loc2_:String = "";
         var _loc1_:int = TigerMachineModule.getInstance().machineData.restRound;
         if(_loc1_ > 0)
         {
            _loc2_ = "\n  ★ 在猫猫时间宝箱抽奖";
         }
         return _loc2_;
      }
      
      private static function getGPReward() : String
      {
         var _loc1_:String = "";
         if(GameData.me.IAmGP)
         {
            if(!GPControl.getInstance().myGPData.hasGetDayReward)
            {
               _loc1_ += "\n  ★ 领取GP经验buff";
            }
            if(!GPControl.getInstance().myGPData.hasGetWeekReward)
            {
               _loc1_ += "\n  ★ 领取GP每周礼包";
            }
         }
         return _loc1_;
      }
   }
}

