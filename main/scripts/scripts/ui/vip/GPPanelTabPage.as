package ui.vip
{
   import cfg.Global;
   import control.JumpToModuleControl;
   import control.data.DataSoulPalace;
   import control.gp.GPControl;
   import control.gp.protocal.GPOpenRewardSend;
   import control.room.RoomControl;
   import data.GameData;
   import data.gp.GPLevelData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.vip.VipEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chuochuowo.changeAbility.ChangeAbilityModule;
   import func.superEvolution.SuperEvolutionModule;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.base.ChooseRewardPanel;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class GPPanelTabPage extends CommonSubUI
   {
      
      private var m_mcGPBmp:MovieClip;
      
      private var m_gridGPOpenRewardVec:Vector.<F_absGrid>;
      
      private var m_btnHunterSoul:SimpleButton;
      
      private var m_btnOpenReward:SimpleButton;
      
      private var m_txtNormalTime:TextField;
      
      private var m_txtGPTime:TextField;
      
      private var m_btnMachao:SimpleButton;
      
      private var m_btnExp:SimpleButton;
      
      private var m_btnWeekPack:SimpleButton;
      
      private var m_btnLevelUp:SimpleButton;
      
      private var m_btnInfo:SimpleButton;
      
      private var m_mcGpLevel:MovieClip;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_mcGotExp:MovieClip;
      
      private var m_mcGotWeek:MovieClip;
      
      private var m_mcGotOpenReward:MovieClip;
      
      public function GPPanelTabPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_mcGPBmp = m_content["fla_mcGPBmp"];
         m_gridGPOpenRewardVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            m_gridGPOpenRewardVec.push(new F_absGrid(0,m_content["fla_gridReward" + _loc2_]));
            _loc2_++;
         }
         m_btnHunterSoul = m_content["fla_btnPalace"];
         m_btnOpenReward = m_content["fla_btnOpenReward"];
         m_btnExp = m_content["fla_btnGetExpUpReward"];
         m_btnWeekPack = m_content["fla_btnGetWeekReward"];
         m_btnLevelUp = m_content["fla_btnLevelUp"];
         m_btnMachao = m_content["fla_btnMachao"];
         m_btnMachao.visible = false;
         m_txtGPTime = m_content["fla_txtExtraTime"];
         m_txtNormalTime = m_content["fla_txtNormalTime"];
         m_btnInfo = m_content["fla_btnGPInfo"];
         m_mcGpLevel = m_content["fla_mcGPLevel"];
         m_mcGotExp = m_content["fla_mcGot1"];
         m_mcGotWeek = m_content["fla_mcGot2"];
         m_mcGotOpenReward = m_content["fla_mcGotOpenReward"];
         addListener();
      }
      
      private function addListener() : void
      {
         m_btnHunterSoul.addEventListener("click",onHunterSoulClick);
         m_btnExp.addEventListener("click",onClickDayReward);
         m_btnLevelUp.addEventListener("click",onClickToLevelUp);
         m_btnMachao.addEventListener("click",onMachaoClick);
         m_btnOpenReward.addEventListener("click",onOpenRewardClick);
         m_btnWeekPack.addEventListener("click",onClickWeekReward);
         m_btnInfo.addEventListener("click",onInfoClick);
      }
      
      private function onInfoClick(param1:MouseEvent) : void
      {
         GPRightPreview.getInstance().readyToUpdateWhenMainData(1,false);
         GPRightPreview.getInstance().show();
      }
      
      private function onOpenRewardClick(param1:MouseEvent) : void
      {
         var _loc3_:GPLevelData = null;
         var _loc2_:int = GPControl.getInstance().selectedGpLevel;
         switch(_loc2_ - 1)
         {
            case 0:
               break;
            case 9:
               ChangeAbilityModule.getInstance().customFunc = rareSoulChoose;
               ChangeAbilityModule.getInstance().openPanel();
               break;
            default:
               _loc3_ = GPControl.getInstance().getGPLevelData(_loc2_);
               if(_loc3_)
               {
                  if(_loc3_.openRewardVec.length <= 1)
                  {
                     GPOpenRewardSend.request_get_vip_open_reward(_loc2_,1);
                     break;
                  }
                  if(_loc3_.openRewardSpecial == 2)
                  {
                     GPOpenRewardSend.request_get_vip_open_reward(_loc2_,1);
                     break;
                  }
                  ChooseRewardPanel.getInstance().readyToUpdateWhenMainData(_loc3_.openRewardVec,requestOpenReward);
                  ChooseRewardPanel.getInstance().show();
                  PromptControl.getInstance().autoDestroyText("打开 选择奖励界面 ");
               }
         }
      }
      
      private function requestOpenReward(param1:int) : void
      {
         var _loc2_:int = GPControl.getInstance().selectedGpLevel;
         GPOpenRewardSend.request_get_vip_open_reward(_loc2_,param1 + 1);
      }
      
      private function rareSoulChoose(param1:int, param2:int) : void
      {
         GPOpenRewardSend.request_get_vip_open_reward(10,1,param1,param2);
      }
      
      private function onMachaoClick(param1:MouseEvent) : void
      {
         SuperEvolutionModule.getInstance().openSelectPanel(10014);
      }
      
      private function onClickDayReward(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("GET_DAY_REWARD"));
      }
      
      private function onClickWeekReward(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("GET_WEEK_REWARD"));
      }
      
      private function onClickToLevelUp(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间中不能使用GP升级功能");
            return;
         }
         if(!GameData.me.canGPLevelUp)
         {
            Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
            return;
         }
         GPControl.getInstance().closePanel();
         DataSoulPalace.getInstance().openLevelUp(SoulModel.getInstance().getCurSoulId());
         ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
      }
      
      private function onHunterSoulClick(param1:MouseEvent) : void
      {
         m_parentPanel.hide();
         JumpToModuleControl.jumpToHunterSoul(10055);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:int = GPControl.getInstance().selectedGpLevel;
         resetByGPLevel(_loc1_);
      }
      
      public function resetByGPLevel(param1:int) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         unVisibleAll();
         if(param1 < 1 && param1 > 12)
         {
            param1 = 1;
         }
         var _loc4_:GPLevelData = GPControl.getInstance().getGPLevelData(param1);
         m_mcGPBmp.gotoAndStop(param1);
         m_mcGpLevel.gotoAndStop(param1);
         if(param1 == GPControl.getInstance().myGPData.vipLevel || param1 == 1 && GPControl.getInstance().vipStatus() == 3)
         {
            m_btnLevelUp.visible = true;
            if(GPControl.getInstance().myGPData.hasGetDayReward == false)
            {
               m_btnExp.visible = true;
            }
            else
            {
               m_mcGotExp.visible = true;
            }
            if(GPControl.getInstance().myGPData.hasGetWeekReward == false)
            {
               m_btnWeekPack.visible = true;
            }
            else
            {
               m_mcGotWeek.visible = true;
            }
         }
         if(param1 == 1)
         {
            m_btnHunterSoul.visible = true;
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < m_gridGPOpenRewardVec.length)
            {
               if(_loc3_ < _loc4_.openRewardVec.length)
               {
                  m_gridGPOpenRewardVec[_loc3_].visible = true;
                  _loc5_ = _loc4_.openRewardVec[_loc3_];
                  if(param1 == 12)
                  {
                     if(_loc3_ == 0)
                     {
                        m_gridGPOpenRewardVec[_loc3_].x = 120;
                        m_gridGPOpenRewardVec[_loc3_].y = 85;
                     }
                     if(_loc3_ == 1)
                     {
                        m_gridGPOpenRewardVec[_loc3_].x = 120;
                        m_gridGPOpenRewardVec[_loc3_].y = 145;
                     }
                  }
                  else
                  {
                     if(_loc3_ == 0)
                     {
                        m_gridGPOpenRewardVec[_loc3_].x = 120;
                        m_gridGPOpenRewardVec[_loc3_].y = 140;
                     }
                     if(_loc3_ == 1)
                     {
                        m_gridGPOpenRewardVec[_loc3_].x = 170;
                        m_gridGPOpenRewardVec[_loc3_].y = 140;
                     }
                  }
                  m_gridGPOpenRewardVec[_loc3_].addOrUpdateIcon(_loc5_);
               }
               else
               {
                  m_gridGPOpenRewardVec[_loc3_].visible = false;
               }
               _loc3_++;
            }
            if(param1 <= GPControl.getInstance().myGPData.vipLevel)
            {
               if(GPControl.getInstance().openRewardStatusArr[param1] != 1)
               {
                  m_btnOpenReward.visible = true;
               }
               else
               {
                  m_mcGotOpenReward.visible = true;
               }
            }
         }
         _loc2_ = 0;
         while(_loc2_ < m_gridVec.length)
         {
            if(_loc2_ >= _loc4_.weekRewardVec.length)
            {
               m_gridVec[_loc2_].removeIcon();
            }
            else
            {
               m_gridVec[_loc2_].addOrUpdateIcon(_loc4_.weekRewardVec[_loc2_]);
            }
            _loc2_++;
         }
      }
      
      private function unVisibleAll() : void
      {
         var _loc1_:int = 0;
         m_btnExp.visible = false;
         m_btnHunterSoul.visible = false;
         m_btnLevelUp.visible = false;
         m_btnOpenReward.visible = false;
         m_btnWeekPack.visible = false;
         m_mcGotExp.visible = false;
         m_mcGotWeek.visible = false;
         _loc1_ = 0;
         while(_loc1_ < m_gridGPOpenRewardVec.length)
         {
            m_gridGPOpenRewardVec[_loc1_].visible = false;
            _loc1_++;
         }
         m_mcGotOpenReward.visible = false;
      }
   }
}

