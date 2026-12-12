package ui.social.relation
{
   import cfg.Global;
   import data.GameData;
   import data.friendData.FriendRoleData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class RelationRewardGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnGet:SimpleButton;
      
      private var m_txtDesc:F_label;
      
      private var m_mcGet:MovieClip;
      
      private var m_mcReward:MovieClip;
      
      private var m_obj:Object;
      
      public function RelationRewardGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtDesc = new F_label(m_content["fla_txtDesc"]);
         m_mcGet = m_content["fla_mcGet"] as MovieClip;
         m_btnGet = m_content["fla_btnGet"] as SimpleButton;
         this.m_btnGet.addEventListener("click",onGetClick);
         Global.g_LocalEvents.addEventListener("GET_RELATION_REWARD_UPDATE",getRewardUpdate);
      }
      
      private function getRewardUpdate(param1:LocalEvent) : void
      {
         if(this.m_obj && int(param1.Parameter) == int(this.m_obj["Id"]))
         {
            this.m_mcGet.visible = true;
            this.m_btnGet.visible = false;
            this.m_obj.status = 0;
         }
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         if(!m_obj)
         {
            PromptControl.getInstance().autoDestroyText("奖励不存在");
            return;
         }
         if(m_obj.status == 0)
         {
            PromptControl.getInstance().autoDestroyText("奖励已领取");
            return;
         }
         if(m_obj.status == 1)
         {
            PromptControl.getInstance().autoDestroyText("未达到领取条件");
            return;
         }
         MasterApprenticeSend.sendGetRelationReward(int(this.m_obj["Id"]));
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         m_obj = param1;
         if(this.m_mcReward)
         {
            if(this.m_mcReward.parent)
            {
               this.m_mcReward.parent.removeChild(this.m_mcReward);
            }
            this.m_mcReward = null;
         }
         if(param1)
         {
            this.m_content.visible = true;
            if(param1["Title"])
            {
               m_mcReward = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + param1["Title"]) as MovieClip;
               m_mcReward.x = -23;
            }
            else if(param1["MaskId"])
            {
               m_mcReward = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_SoulMask_" + param1["MaskId"]) as MovieClip;
               if(m_mcReward)
               {
                  m_mcReward.x = 35;
                  m_mcReward.y = 12;
               }
            }
            else if(param1["EmojiId"])
            {
               m_mcReward = Global.g_ResourcesManager.getResForDisObj("Fla_Emoji_" + param1["EmojiId"]) as MovieClip;
               if(m_mcReward)
               {
                  m_mcReward.x = 30;
                  m_mcReward.y = 5;
               }
            }
            if(this.m_mcReward)
            {
               this.m_content.addChild(this.m_mcReward);
            }
            this.m_mcGet.visible = param1.status == 0;
            this.m_btnGet.visible = param1.status != 0;
            if(param1.status == 1)
            {
               this.m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_btnGet.filters = null;
            }
            _loc2_ = checkHasCount(param1);
            this.m_txtDesc.htmlText = param1["Desc"] + "(" + _loc2_ + "/" + param1["Num"] + ")";
         }
         else
         {
            this.m_content.visible = false;
         }
      }
      
      private function checkHasCount(param1:Object) : int
      {
         var _loc5_:FriendRoleData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = int(param1["Type"]);
         var _loc8_:int = int(param1["Level"]);
         var _loc4_:int = int(param1["Num"]);
         var _loc2_:Array = GameData.g_friendList.values();
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc7_];
            if(_loc5_.relation == _loc3_ && _loc5_.relationLv >= _loc8_)
            {
               _loc6_++;
            }
            _loc7_++;
         }
         return _loc6_;
      }
   }
}

