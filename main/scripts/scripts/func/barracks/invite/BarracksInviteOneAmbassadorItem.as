package func.barracks.invite
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.inviteFriends.Send;
   import ui.inviteFriends.InviteFriendsControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class BarracksInviteOneAmbassadorItem
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGetReward:F_button;
      
      private var m_mcRewardVec:Vector.<F_absGrid>;
      
      private var m_textDescribe:F_label;
      
      private var m_index:int;
      
      public function BarracksInviteOneAmbassadorItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         this.m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         m_btnGetReward = new F_button(m_content["fla_btnGetReward"] as SimpleButton);
         m_mcRewardVec = new Vector.<F_absGrid>();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            m_mcRewardVec.push(new F_absGrid(_loc2_,m_content["fla_mcReward" + (_loc2_ + 1)]));
            _loc2_++;
         }
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
         var _loc1_:Array = InviteFriendsControl.getInstance().initReward();
         m_textDescribe.text = _loc1_[this.m_index][0];
         m_mcRewardVec[0].addOrUpdateIcon(GameData.g_propList.getProp(_loc1_[this.m_index][1]));
         m_mcRewardVec[1].addOrUpdateIcon(GameData.g_propList.getProp(_loc1_[this.m_index][2]));
         m_btnGetReward.addEventListener("click",onClick);
      }
      
      public function refresh() : void
      {
         this.m_btnGetReward.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         Send.sendGetReward(this.m_index + 1);
      }
   }
}

