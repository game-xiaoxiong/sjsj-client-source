package ui.adventure.newPanel
{
   import Loading.LoadingConf;
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureMapPointData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import func.mission.MissionModule;
   import func.soulChangePanel.SoulChangePanelControl;
   import func.tiangou.TiangouModule;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.soul.Send;
   import newFunc.DrigBottle.DrigBottleControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import utils.ConnectLog;
   import wx.core.UIComponent;
   
   public class AdventureWorldMap extends UIComponent
   {
      
      private var m_map:MovieClip;
      
      private var m_btnList:Vector.<AdventureNewButton>;
      
      private var m_closeBtn:F_button;
      
      private var m_backBtn:F_button;
      
      private var m_goBtn:F_button;
      
      private var m_expBuffBtn:F_button;
      
      private var m_mask:MovieClip;
      
      private var m_pointInfo:AdventurePointInfo;
      
      private var m_mcGuideTip:MovieClip;
      
      private var m_mcAnimation:MovieClip;
      
      private var m_lineShape:AdventureLine;
      
      private var m_lineShape1:AdventureLine;
      
      private var m_btnHolder:MovieClip;
      
      private var m_btnHolder1:MovieClip;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,10,10,6,1,true)];
      
      private var m_bottleVec:Vector.<MovieClip>;
      
      private var m_data:Array;
      
      public function AdventureWorldMap()
      {
         super();
         exclusiveType = 1;
         layer = 7;
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:AdventureNewButton = null;
         var _loc6_:int = 0;
         var _loc7_:F_button = null;
         var _loc8_:int = 0;
         m_map = Global.g_ResourcesManager.getResForDisObj("SJ_Shipping_WorldMap") as MovieClip;
         addElement(m_map);
         TiangouModule.skyChange.pushAdventureBackGround(m_map["fla_mcAdventureBackGround"] as MovieClip);
         TiangouModule.skyChange.AdventureBackGroundGotoStop(1);
         m_closeBtn = new F_button(m_map["fla_btnClose"] as SimpleButton);
         m_backBtn = new F_button(m_map["fla_btnBack"] as SimpleButton);
         m_backBtn.visible = false;
         m_goBtn = new F_button(m_map["fla_btnGo"] as SimpleButton);
         m_expBuffBtn = new F_button(m_map["fla_btnExpBuff"] as SimpleButton);
         m_closeBtn.addEventListener("click",onClickCloseBtn);
         m_backBtn.addEventListener("click",onClickBack);
         m_goBtn.addEventListener("click",onClickGo);
         m_expBuffBtn.addEventListener("click",onClickExpBuff);
         m_mcGuideTip = m_map["fla_mcGuideTip"] as MovieClip;
         m_mcAnimation = m_mcGuideTip["fla_mcAnimation"] as MovieClip;
         m_mcGuideTip.mouseChildren = false;
         m_mcGuideTip.mouseEnabled = false;
         MissionModule.getInstance().pushMissionTip(0,m_mcGuideTip);
         this.hideGuideTip();
         m_mask = m_map["fla_mcMask"] as MovieClip;
         m_pointInfo = new AdventurePointInfo(m_map["fla_mcGroupInfo"] as MovieClip);
         m_lineShape = new AdventureLine();
         m_btnList = new Vector.<AdventureNewButton>();
         m_btnHolder = m_map["fla_mcButtonHolder"];
         m_btnHolder.mouseEnabled = false;
         var _loc1_:Array = AdventureModel.getInstance().getMapPointList1();
         for each(var _loc9_:AdventureMapPointData in _loc1_)
         {
            _loc2_ = new AdventureNewButton();
            _loc2_.init(_loc9_,m_lineShape);
            m_btnHolder.addChildAt(_loc2_,0);
            m_btnList.push(_loc2_);
         }
         m_btnHolder.addChildAt(m_lineShape,0);
         m_lineShape1 = new AdventureLine();
         m_btnHolder1 = m_map["fla_mcButtonHolder1"];
         m_btnHolder1.visible = false;
         m_btnHolder1.mouseEnabled = false;
         _loc1_ = AdventureModel.getInstance().getMapPointList2();
         for each(_loc9_ in _loc1_)
         {
            _loc2_ = new AdventureNewButton();
            _loc2_.init(_loc9_,m_lineShape1);
            m_btnHolder1.addChildAt(_loc2_,0);
            m_btnList.push(_loc2_);
         }
         m_btnHolder1.addChildAt(m_lineShape1,0);
         var _loc3_:MovieClip = m_map["fla_btnPanel"] as MovieClip;
         var _loc4_:SimpleButton = _loc3_["fla_ButtonGP"] as SimpleButton;
         _loc4_.addEventListener("click",onGP);
         this.pushMovingObject(_loc4_);
         var _loc5_:Array = ["fla_ButtonRecharge","fla_ButtonSoul","fla_ButtonPackage","fla_ButtonSkill","fla_ButtonMaterial"];
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc7_ = new F_button(_loc3_[_loc5_[_loc6_]] as SimpleButton);
            _loc7_.index = _loc6_ + 1;
            _loc7_.addEventListener("click",onClickButton);
            _loc6_++;
         }
         m_bottleVec = new Vector.<MovieClip>();
         _loc8_ = 0;
         while(_loc8_ < 3)
         {
            m_bottleVec.push(m_map["fla_button" + (_loc8_ + 1)]);
            m_bottleVec[_loc8_].visible = false;
            m_bottleVec[_loc8_].addEventListener("click",onBottleClick);
            m_bottleVec[_loc8_].addEventListener("mouseOver",onMouseOver);
            m_bottleVec[_loc8_].addEventListener("mouseOut",onMouseOut);
            _loc8_++;
         }
      }
      
      private function onBottleClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = m_bottleVec.indexOf(MovieClip(param1.currentTarget));
         _loc3_ = 0;
         while(_loc3_ < m_data.length)
         {
            if(m_data[_loc3_][1] == _loc2_ + 1)
            {
               DrigBottleControl.getInstance().openPanel(1,_loc2_ + 1,m_data[_loc3_][3],m_data[_loc3_][4],m_data[_loc3_][5]);
            }
            _loc3_++;
         }
      }
      
      public function updateBottle() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         m_data = AdventureMapContorl.getInstance().m_data;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_bottleVec[_loc2_].visible = false;
            _loc2_++;
         }
         _loc1_ = 0;
         while(_loc1_ < m_data.length)
         {
            if(m_data[_loc1_][2] == 0)
            {
               m_bottleVec[m_data[_loc1_][1] - 1].visible = true;
            }
            _loc1_++;
         }
      }
      
      private function onClickButton(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switch(int(_loc2_.index) - 1)
         {
            case 0:
               PayJs.ShowPayView();
               break;
            case 1:
               SoulChangePanelControl.getInstance().openPanel();
               break;
            case 2:
               StaticModule.BackPackModule.openOrClosePanel();
               break;
            case 3:
               ModuleManager.getInstance().openPanel(StaticModule.name_SkillLearn);
               break;
            case 4:
               WeaponSystemControl.getInstance().openBackPanel();
         }
      }
      
      private function onGP(param1:MouseEvent) : void
      {
         GPControl.getInstance().openPanel();
      }
      
      private function showInfo(param1:AdventureGroup) : void
      {
         m_pointInfo.resetData(param1);
      }
      
      private function hideInfo(param1:AdventureGroup) : void
      {
         m_pointInfo.resetData(null);
      }
      
      private function onClickCloseBtn(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().closePanel();
         RoomControl.getInstance().closePanel();
      }
      
      private function onClickBack(param1:MouseEvent) : void
      {
         m_pointInfo.visible = true;
         TiangouModule.skyChange.AdventureBackGroundGotoStop(1);
         m_backBtn.visible = false;
         m_btnHolder1.visible = false;
         m_btnHolder.visible = true;
         m_goBtn.visible = true;
         m_mcGuideTip.visible = true;
         MissionModule.getInstance().pushMissionTip(0,m_mcGuideTip);
         this.updateExpBuff();
      }
      
      private function onClickGo(param1:MouseEvent) : void
      {
         m_pointInfo.visible = false;
         m_goBtn.visible = false;
         m_btnHolder.visible = false;
         TiangouModule.skyChange.AdventureBackGroundGotoStop(2);
         m_backBtn.visible = true;
         m_btnHolder1.visible = true;
         m_expBuffBtn.visible = false;
         m_mcGuideTip.visible = false;
      }
      
      private function onClickExpBuff(param1:MouseEvent) : void
      {
         if(LoadingConf.g_isMobile)
         {
            ConnectLog.getInstance().visible = !ConnectLog.getInstance().visible;
         }
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(_loc2_.ball.soulRebirth == 0)
         {
            PromptControl.getInstance().autoDestroyText("洪荒之力过于强大，只有出战武魂是转生武魂才能领取哦");
            return;
         }
         var _loc4_:String = "洪荒之力：提高转生武魂副本打怪获取的经验，效果持续30分钟，领取后即时生效！";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"提示",4);
         _loc3_.yesLabel = "领取";
         _loc3_.noLabel = "取消";
         _loc3_.yesCallBack = doGetExpBuff;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function doGetExpBuff() : void
      {
         Send.sendGetExpBuff(1);
      }
      
      public function resetMask() : void
      {
         if(m_mask)
         {
            m_mask.visible = AdventureMapContorl.getInstance().m_showMask;
         }
      }
      
      public function openInit() : void
      {
         var _loc3_:AdventureGroup = null;
         var _loc2_:AdventureMapPointData = null;
         resetButton();
         resetGuide();
         resetMask();
         var _loc1_:Array = AdventureModel.getInstance().getMapPointList();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.hasGold == 1 && AdventureModel.getInstance().checkPointStatus(_loc2_.id) == 2)
            {
               _loc3_ = AdventureModel.getInstance().getGroupById(_loc2_.groupId);
               break;
            }
         }
         if(_loc3_ == null)
         {
            for each(_loc2_ in _loc1_)
            {
               if(_loc2_.hasGold == 1 && AdventureModel.getInstance().checkPointStatus(_loc2_.id) == 5)
               {
                  _loc3_ = AdventureModel.getInstance().getGroupById(_loc2_.groupId);
                  break;
               }
            }
         }
         showInfo(_loc3_);
         this.updateExpBuff();
      }
      
      private function updateExpBuff() : void
      {
         m_expBuffBtn.visible = AdventureMapContorl.getInstance().expBuffState;
      }
      
      private function resetButton() : void
      {
         m_lineShape.graphics.clear();
         for each(var _loc1_:AdventureNewButton in m_btnList)
         {
            _loc1_.update();
         }
      }
      
      public function updateHellDoor(param1:Boolean) : void
      {
      }
      
      private function onHellDoorClick(param1:MouseEvent) : void
      {
         var _loc3_:String = "冥界已被董卓封印！";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示");
         _loc2_.yesLabel = "我知道了";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function resetGuide() : void
      {
         if(MissionModule.getInstance().hasUnfinishTask(9))
         {
            this.showGuideTip();
         }
         else
         {
            this.hideGuideTip();
         }
      }
      
      private function showGuideTip() : void
      {
         MissionModule.getInstance().showMissionGuideTip(0);
      }
      
      private function hideGuideTip() : void
      {
         MissionModule.getInstance().hideMissionGuideTip(0);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:int = m_bottleVec.indexOf(MovieClip(param1.currentTarget));
         m_bottleVec[_loc2_].filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:int = m_bottleVec.indexOf(MovieClip(param1.currentTarget));
         m_bottleVec[_loc2_].filters = null;
      }
   }
}

