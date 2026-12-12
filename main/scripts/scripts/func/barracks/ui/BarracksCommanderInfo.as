package func.barracks.ui
{
   import Loading.LoadingConf;
   import control.ui.ChatMessageControl;
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import func.barracks.BarracksModule;
   import func.barracks.data.BarracksPlayerData;
   import net.protocol.chat.Send;
   import render.role.PlayerFashion;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   
   public class BarracksCommanderInfo
   {
      
      private var m_content:MovieClip;
      
      private var m_data:PlayerData;
      
      private var m_avatar:MovieClip;
      
      private var m_fashion:PlayerFashion;
      
      private var m_line:F_label;
      
      private var m_name:F_label;
      
      private var m_campLevel:F_label;
      
      private var m_soulLevel:F_label;
      
      private var m_graduates:F_label;
      
      private var m_btnLevelUp:SimpleButton;
      
      private var m_btnTalk:SimpleButton;
      
      private var m_btnFriend:SimpleButton;
      
      public function BarracksCommanderInfo(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_avatar = m_content["fla_mcPlayerHead"]["fla_mcPlayerHeadHolder"] as MovieClip;
         m_fashion = new PlayerFashion();
         m_fashion.setNationIconVisible(false);
         m_avatar.addChild(m_fashion);
         m_line = new F_label(m_content["fla_textLine"] as TextField);
         m_name = new F_label(m_content["fla_textPlayerName"] as TextField);
         m_campLevel = new F_label(m_content["fla_textCampLevel"] as TextField);
         m_soulLevel = new F_label(m_content["fla_textSoulLevel"] as TextField);
         m_graduates = new F_label(m_content["fla_textGraduates"] as TextField);
         m_btnLevelUp = m_content["fla_btnLevelUp"] as SimpleButton;
         m_btnLevelUp.addEventListener("click",onLevelUp);
         m_btnTalk = m_content["fla_btnTalk"] as SimpleButton;
         m_btnTalk.addEventListener("click",onTalk);
         m_btnFriend = m_content["fla_btnFriend"] as SimpleButton;
         m_btnFriend.addEventListener("click",onFriend);
      }
      
      private function onTalk(param1:MouseEvent) : void
      {
         OtherPlayerInfoControl.getInstance().showPlayerInfo(m_data,1);
         ChatMessageControl.getInstance().openWindow(m_data.name,m_data.id);
      }
      
      private function onFriend(param1:MouseEvent) : void
      {
         Send.findFriendByName(m_data.name);
      }
      
      private function onLevelUp(param1:MouseEvent) : void
      {
         BarracksModule.getInstance().openLevelUp();
      }
      
      public function setdata(param1:BarracksPlayerData, param2:Dictionary) : void
      {
         if(param1 == null)
         {
            return;
         }
         m_data = param1.playerData;
         if(m_data == null)
         {
            return;
         }
         if(m_data.name == null)
         {
            if(!LoadingConf.g_releaseVer)
            {
               PromptControl.getInstance().debugText("出错了，名字不能为空");
            }
            return;
         }
         m_name.text = m_data.name;
         var _loc3_:int = int(param1.hashData[4]);
         if(_loc3_ > 0)
         {
            m_line.text = _loc3_.toString();
         }
         else
         {
            m_line.text = "离";
         }
         m_campLevel.text = String(param2[1]);
         m_soulLevel.text = String(param1.hashData[3]);
         m_graduates.text = String(param2[2]);
         if(m_data.id == GameData.me.id)
         {
            m_fashion.reset(GameData.me);
            m_btnTalk.visible = false;
            m_btnFriend.visible = false;
         }
         else
         {
            m_fashion.reset(m_data);
            m_btnTalk.visible = true;
            m_btnFriend.visible = true;
         }
      }
   }
}

