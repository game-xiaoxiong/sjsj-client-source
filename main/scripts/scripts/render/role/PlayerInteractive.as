package render.role
{
   import cfg.Global;
   import data.DataChatMsg;
   import data.GameData;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import ui.prompt.PromptControl;
   
   public class PlayerInteractive extends Sprite
   {
      
      public static const LEFT:int = -1;
      
      public static const RIGHT:int = 1;
      
      public var isRenderFace:Boolean;
      
      public var m_text:TextField;
      
      private var m_textWidth:int;
      
      private var m_faceLayer:Sprite;
      
      private var m_chatMsgData:DataChatMsg;
      
      private var m_bubbleBg:DisplayObject;
      
      private var m_weiBa:Bitmap;
      
      private var m_message:String;
      
      private var m_faceList:Array;
      
      private var stopRender:Boolean;
      
      private var m_pause:int;
      
      private var m_btnFriend:SimpleButton;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_btnChat:SimpleButton;
      
      private var m_btnInfo:SimpleButton;
      
      private var m_content:MovieClip;
      
      private var m_isMouseOver:Boolean;
      
      private var m_data:PlayerData;
      
      public function PlayerInteractive()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_Player_Interactive_Mc") as MovieClip;
         this.addChild(m_content);
         m_btnAdd = m_content["fla_btnAdd"];
         m_btnChat = m_content["fla_btnChat"];
         m_btnInfo = m_content["fla_btnInfo"];
         m_btnFriend = m_content["fla_btnFriend"];
         this.m_btnAdd.addEventListener("click",onAddClick);
         this.m_btnChat.addEventListener("click",onChatClick);
         this.m_btnInfo.addEventListener("click",onInfoClick);
         this.m_btnFriend.addEventListener("click",onFriendClick);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_isMouseOver = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_isMouseOver = false;
      }
      
      public function get isMouseOver() : Boolean
      {
         return this.m_isMouseOver;
      }
      
      private function onAddClick(param1:MouseEvent) : void
      {
         OptionsControl.getInstance().addFriendHandler(m_data.name,m_data.id);
      }
      
      private function onChatClick(param1:MouseEvent) : void
      {
         OptionsControl.getInstance().privateChatHandler(this.m_data.name,this.m_data.id);
      }
      
      private function onInfoClick(param1:MouseEvent) : void
      {
         OtherPlayerInfoControl.getInstance().showPlayerInfo(this.m_data);
      }
      
      private function onFriendClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().autoDestroyText("已经是好友");
      }
      
      public function update(param1:PlayerData) : void
      {
         this.m_data = param1;
         var _loc2_:FriendRoleData = GameData.g_friendList.getValue(param1.name);
         this.m_btnAdd.visible = !_loc2_;
         this.m_btnFriend.visible = _loc2_;
      }
   }
}

