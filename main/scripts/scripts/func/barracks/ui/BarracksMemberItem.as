package func.barracks.ui
{
   import control.HintTextControl;
   import control.MoneyControl;
   import control.ui.ChatMessageControl;
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.data.BarracksPlayerData;
   import func.barracks.protocal.GodCampSend;
   import net.protocol.chat.Send;
   import render.role.PlayerFashion;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import utils.DateManage;
   
   public class BarracksMemberItem
   {
      
      private const MEM_STATUS:Array = ["SJ_Barracks_Silent","SJ_Barracks_Steady","SJ_Barracks_Active"];
      
      private var m_content:MovieClip;
      
      private var m_data:BarracksPlayerData;
      
      private var m_playerData:PlayerData;
      
      private var m_memType:int;
      
      private var m_isCmd:Boolean;
      
      private var m_name:F_playerName;
      
      private var m_backGround:MovieClip;
      
      private var m_mcMemType:F_itemType;
      
      private var m_avatar:MovieClip;
      
      private var m_fashion:PlayerFashion;
      
      private var m_vit:F_label;
      
      private var m_energy:F_label;
      
      private var m_days:F_label;
      
      private var m_line:F_label;
      
      private var m_btnTalk:F_button;
      
      private var m_btnDelete:F_button;
      
      private var m_btnFriend:F_button;
      
      private var m_btnVit:F_button;
      
      private var m_btnEnergy:F_button;
      
      private var m_mcVitCD:MovieClip;
      
      private var m_mcExpCD:MovieClip;
      
      private var m_numVit:int;
      
      private var m_numExp:int;
      
      private var m_numLine:int;
      
      public function BarracksMemberItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_name = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_backGround = m_content["fla_mcBackGround"] as MovieClip;
         m_backGround.gotoAndStop(1);
         m_mcMemType = new F_itemType(m_content["fla_mcType"] as MovieClip);
         m_avatar = m_content["fla_mcIconHolder"]["fla_mcPlayerHeadHolder"] as MovieClip;
         m_fashion = new PlayerFashion();
         m_fashion.setNationIconVisible(false);
         m_avatar.addChild(m_fashion);
         m_vit = new F_label(m_content["fla_textVit"] as TextField);
         m_energy = new F_label(m_content["fla_textEnergy"] as TextField);
         m_days = new F_label(m_content["fla_textDays"] as TextField);
         m_line = new F_label(m_content["fla_textLine"] as TextField);
         m_btnTalk = new F_button(m_content["fla_btnTalk"] as SimpleButton);
         m_btnTalk.addEventListener("click",onClickTalk);
         m_btnDelete = new F_button(m_content["fla_btnDelete"] as SimpleButton);
         m_btnDelete.addEventListener("click",onClickDelete);
         m_btnFriend = new F_button(m_content["fla_btnFriend"] as SimpleButton);
         m_btnFriend.addEventListener("click",onClickFriend);
         m_btnVit = new F_button(m_content["fla_btnVit"] as SimpleButton);
         m_btnVit.addEventListener("click",onGetVit);
         m_btnEnergy = new F_button(m_content["fla_btnEnergy"] as SimpleButton);
         m_btnEnergy.addEventListener("click",onGetEnergy);
         m_mcVitCD = m_content["fla_mcCoolDownVit"] as MovieClip;
         m_mcVitCD.gotoAndStop(m_mcVitCD.totalFrames);
         m_mcExpCD = m_content["fla_mcCoolDownExp"] as MovieClip;
         m_mcExpCD.gotoAndStop(m_mcExpCD.totalFrames);
      }
      
      private function showCoolDown() : void
      {
         m_mcExpCD.play();
         m_mcVitCD.play();
      }
      
      private function onGetVit(param1:MouseEvent) : void
      {
         showCoolDown();
         var _loc2_:int = GameData.me.maxVit - GameData.me.nowVit;
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你的活力满了");
         }
         else if(m_numVit > _loc2_)
         {
            GodCampSend.requestCommanderReward(1,_loc2_,m_playerData.id);
         }
         else
         {
            GodCampSend.requestCommanderReward(1,m_numVit,m_playerData.id);
         }
      }
      
      private function onGetEnergy(param1:MouseEvent) : void
      {
         showCoolDown();
         var _loc2_:int = GameData.me.maxExp - GameData.me.nowExp;
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你的能量满了");
         }
         else if(m_numExp > _loc2_)
         {
            GodCampSend.requestCommanderReward(2,_loc2_,m_playerData.id);
         }
         else
         {
            GodCampSend.requestCommanderReward(2,m_numExp,m_playerData.id);
         }
      }
      
      private function onClickTalk(param1:MouseEvent) : void
      {
         if(m_numLine <= 0)
         {
            PromptControl.getInstance().autoDestroyText("该玩家当前不在线");
            return;
         }
         ChatMessageControl.getInstance().openWindow(m_playerData.name,m_playerData.id);
      }
      
      private function onClickDelete(param1:MouseEvent) : void
      {
         m_btnDelete.enabled = false;
         if(m_isCmd)
         {
            if(m_memType == 0)
            {
               GodCampSend.requestKickSoldier(m_playerData.id,0);
            }
            else if(m_memType == 1)
            {
               HintTextControl.getInstance().showMsgById(3202,requestToKick);
            }
            else if(m_memType == 2)
            {
               PromptControl.getInstance().autoDestroyText("该成员是活跃的，你不能将踢除他");
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你不是少将，不能删除成员！");
         }
      }
      
      private function requestToKick() : void
      {
         if(MoneyControl.getInstance().sycee < 1000)
         {
            PromptControl.getInstance().autoDestroyText("非绑定的铜币不足");
            return;
         }
         GodCampSend.requestKickSoldier(m_playerData.id);
      }
      
      private function onClickFriend(param1:MouseEvent) : void
      {
         m_btnTalk.enabled = false;
         Send.findFriendByName(m_playerData.name);
      }
      
      private function enableBtn() : void
      {
         m_btnDelete.enabled = false;
         m_btnEnergy.enabled = false;
         m_btnVit.enabled = false;
         m_btnFriend.enabled = false;
         m_btnTalk.enabled = false;
         m_line.text = "离";
         m_vit.text = "0";
         m_energy.text = "0";
         m_days.text = "0";
         m_name.text = "快招人吧";
         m_backGround.gotoAndStop(2);
         m_fashion.visible = false;
         m_mcMemType.setIcon("");
      }
      
      public function setData(param1:BarracksPlayerData = null, param2:int = 1) : void
      {
         m_data = param1;
         if(m_data == null)
         {
            enableBtn();
            return;
         }
         m_playerData = m_data.playerData;
         if(m_playerData == null)
         {
            enableBtn();
            return;
         }
         var _loc4_:int = int(m_data.hashData[2]);
         var _loc3_:int = int(m_data.hashData[1]);
         var _loc5_:int = int(DateManage.getInstance().getPassedTimeAsDay(m_data.hashData[6]));
         if(_loc5_ < 3)
         {
            m_memType = 2;
         }
         else if(_loc5_ < 7)
         {
            m_memType = 1;
         }
         else
         {
            m_memType = 0;
         }
         m_mcMemType.setIcon(MEM_STATUS[m_memType]);
         if(param2 == 1)
         {
            m_isCmd = true;
         }
         else
         {
            m_isCmd = false;
         }
         m_name.update(m_playerData);
         m_fashion.visible = true;
         m_numVit = m_data.hashData[10] / 10;
         m_numExp = m_data.hashData[11];
         m_vit.text = String(m_numVit);
         m_energy.text = String(m_numExp);
         if(_loc3_ > _loc4_)
         {
            m_days.text = String(_loc3_);
         }
         else
         {
            m_days.text = String(_loc4_);
         }
         var _loc6_:int;
         m_numLine = _loc6_ = int(m_data.hashData[4]);
         if(_loc6_ > 0)
         {
            m_line.text = String(_loc6_);
         }
         else
         {
            m_line.text = "离";
         }
         if(m_playerData.id == GameData.me.id)
         {
            m_fashion.reset(GameData.me);
            m_backGround.gotoAndStop(1);
            m_btnFriend.enabled = false;
            m_btnTalk.enabled = false;
         }
         else
         {
            m_fashion.reset(m_playerData);
            m_backGround.gotoAndStop(2);
            m_btnFriend.enabled = true;
            m_btnTalk.enabled = true;
         }
         if(param2 != 1 || m_memType == 2)
         {
            m_btnDelete.enabled = false;
         }
         else
         {
            m_btnDelete.enabled = true;
         }
         if(param2 != 1)
         {
            m_btnVit.enabled = false;
            m_btnEnergy.enabled = false;
         }
         else
         {
            m_btnVit.enabled = true;
            m_btnEnergy.enabled = true;
         }
         if(m_numVit <= 0)
         {
            m_btnVit.enabled = false;
         }
         if(m_numExp <= 0)
         {
            m_btnEnergy.enabled = false;
         }
      }
      
      private function checkToday() : Boolean
      {
         var _loc1_:int = m_data.hashData[5] / 86400;
         var _loc2_:int = DateManage.getInstance().getCheckedTime().time / 86400000;
         if(_loc2_ - _loc1_ < 1)
         {
            return true;
         }
         return false;
      }
   }
}

