package ui.pata
{
   import cfg.Global;
   import control.player.RoleMonsterControl;
   import data.GameData;
   import data.pata.PaTaData;
   import flash.display.Sprite;
   import ui.PopUpControl;
   import ui.WindowNotClose;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerData;
   import utils.easing.TweenUtil;
   
   public class PaTaTimeView extends WindowNotClose
   {
      
      public static var ms_myTimeList:Array = [];
      
      private var m_leftTimeView:Sprite;
      
      private var m_funcData:NewTowerData;
      
      private var m_leftTime:int;
      
      private var m_powerLeftTime:int;
      
      public function PaTaTimeView()
      {
         super();
         m_leftTimeView = Global.g_ResourcesManager.getResForDisObj("NSJ_Pata_LeftTime_Spr") as Sprite;
         addChild(m_leftTimeView);
         m_funcData = NewTowerControl.getInstance().funcData;
      }
      
      override public function show() : void
      {
         super.show();
         initTime();
         this.x = 750;
         this.y = 400;
         TweenUtil.tweenTo(this,100,{"onUpdate":onUpdate});
      }
      
      public function onUpdate(param1:Number, param2:*) : void
      {
         if(RoleMonsterControl.getInstance().allMonsterBeKilled() == true)
         {
            m_leftTimeView["f_smallSecond"].text = "00";
            TweenUtil.removeTween(this,false);
            if(GameData.me.isDead == false)
            {
               ms_myTimeList[m_funcData.playingFloor] = 100 - int(m_leftTimeView["f_second"].text);
            }
            return;
         }
         m_leftTimeView["f_second"].text = String(int((1 - param1) * 100));
         var _loc3_:String = String(int((1 - param1) * 10000) % 100);
         if(int((1 - param1) * 10000) % 100 < 10)
         {
            _loc3_ = "0" + _loc3_;
         }
         m_leftTimeView["f_smallSecond"].text = _loc3_;
         if(int((1 - param1) * 100) == 5 && !(RoleMonsterControl.getInstance().allMonsterBeKilled() && GameData.me.mapID === 60100 + 40) && GameData.me.mapID > 60100 && GameData.me.mapID <= 60100 + 40)
         {
            PaTaControl.getInstance().showZhugeLiangPanel();
         }
      }
      
      override public function hide() : void
      {
         TweenUtil.removeTween(this);
         PopUpControl.removePopUp(this);
         var _loc1_:int = m_funcData.playingFloor;
         if(!ms_myTimeList[_loc1_])
         {
            ms_myTimeList[m_funcData.playingFloor] = 100 - int(m_leftTimeView["f_second"].text);
         }
      }
      
      public function onMapSwitchIDChange() : void
      {
         initTime();
      }
      
      public function initTime() : void
      {
         m_leftTime = 100;
         m_powerLeftTime = 0;
         m_leftTimeView["f_second"].text = m_leftTime;
         m_leftTimeView["f_smallSecond"].text = "00";
         var _loc1_:int = m_funcData.playingFloor;
         var _loc2_:Array = PaTaData.heroList;
      }
   }
}

