package ui.room.Speed
{
   import cfg.Global;
   import cfg.constCFG;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.speedCompete.Send;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class SpeedMyRewardPanel extends F_window
   {
      
      private var m_iconVec:Vector.<F_absGrid>;
      
      private var m_textRewardDescribe:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_txtTitle:F_label;
      
      public function SpeedMyRewardPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SpeedOtherRes"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         refresh();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_SpeedMyReward_Mc") as MovieClip;
         super.createChildren();
         m_iconVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_iconVec.push(new F_absGrid(_loc1_,m_mainView["fla_mcIcon" + _loc1_]));
            _loc1_++;
         }
         m_textRewardDescribe = new F_label(m_mainView["fla_textRewardDescribe"] as TextField);
         m_btnConfirm = new F_button(m_mainView["fla_btnGetReward"] as SimpleButton);
         m_btnConfirm.addEventListener("click",onGetReward);
         m_mcHasGet = m_mainView["fla_mcHasGet"] as MovieClip;
         m_txtTitle = new F_label(m_mainView["fla_textTitle"]);
         m_txtTitle.text = "";
         refresh();
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         if(!m_loadCompleted)
         {
            return;
         }
         if(!this.isPopUp)
         {
            return;
         }
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
         {
            _loc3_ = SpeedListData.getInstance().getTopsSpeedByPassId(_loc1_);
            _loc2_ = int(_loc3_[3]);
            if(_loc2_ >= 1 && _loc2_ <= 6)
            {
               this.setIcon(_loc2_,_loc3_[1],"极速模式");
               if(_loc3_[2])
               {
                  this.m_btnConfirm.visible = true;
                  this.m_mcHasGet.visible = false;
               }
               else
               {
                  this.m_btnConfirm.visible = false;
                  this.m_mcHasGet.visible = true;
               }
            }
            m_txtTitle.text = "极速模式奖励";
         }
         else
         {
            _loc2_ = SpeedListData.getInstance().rewardType;
            if(_loc2_ >= 1 && _loc2_ <= 10)
            {
               this.setIcon(_loc2_,SpeedListData.getInstance().preBestTime,"兵贵神速");
               if(SpeedListData.getInstance().canGetReward)
               {
                  this.m_btnConfirm.visible = true;
                  this.m_mcHasGet.visible = false;
               }
               else
               {
                  this.m_btnConfirm.visible = false;
                  this.m_mcHasGet.visible = true;
               }
            }
            m_txtTitle.text = "兵贵神速赛季奖励";
         }
      }
      
      private function setIcon(param1:int, param2:int, param3:String) : void
      {
         var _loc11_:String = null;
         var _loc6_:Array = null;
         var _loc10_:* = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc4_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc4_) > 0)
         {
            _loc6_ = SpeedRewardControl.getInstance().getrewardArrByType(1);
         }
         else
         {
            _loc6_ = SpeedRewardControl.getInstance().getrewardArrByType(0);
         }
         for each(var _loc7_:SpeedRewardItemData in _loc6_)
         {
            if(_loc7_.id == param1)
            {
               _loc8_ = _loc7_.reward;
               _loc9_ = 0;
               while(_loc9_ < 3)
               {
                  if(_loc9_ < _loc8_.length)
                  {
                     _loc5_ = GameData.g_propList.getProp(_loc8_[_loc9_][0]);
                     _loc5_.curHeapNum = _loc8_[_loc9_][1];
                     this.m_iconVec[_loc9_].addOrUpdateIcon(_loc5_);
                  }
                  _loc9_++;
               }
               _loc11_ = "    " + GameData.me.name + "，在上赛季的" + param3 + "中最快通关时间" + "是" + int(param2 / 60) + "分" + int(param2 % 60) + "秒，被世人称为\"" + _loc7_.name + "\"。";
               this.m_textRewardDescribe.text = _loc11_;
            }
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc2_) > 0)
         {
            Send.requestTopsSpeedReward(_loc2_);
         }
         else
         {
            Send.requestSpeedCompeteReward();
         }
      }
   }
}

