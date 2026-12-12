package ui.chat
{
   import cfg.Global;
   import control.ui.ChatControl;
   import control.ui.ChatMessageControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.mainUI.MainUIContorl;
   import ui.messageWindow.chat.PanelMessage;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public final class FunnyChatPanel extends Sprite
   {
      
      private static const BTN_TITLE:Array = ["问好","傻笑","亲吻","偷吻","痴情","景仰","爱意","媚眼","踢人","敲头","挑衅1","挑衅2","耳光","阴险","乞讨","厚颜","讨厌","发疯","恭喜","赞扬"];
      
      private static const BTN_CHAT_TEXT:Array = ["拱手作揖。很有礼貌地对「player」</font>说：“在下「self」，请多指教！”","冲着「player」呵呵地傻笑着……","轻轻地捧起「player」的脸，给了「player」一个无限温柔的吻。","趁「player」不注意，以迅雷不及掩耳之势在「player」脸上亲了一下……","痴痴地望着「player」的身影，口水不禁流了一地……","讨好地对「player」说道：“在下对阁下的景仰之情，犹如滔滔江水连绵不绝。","拉着「player」的手，温柔地默默对视。目光中蕴含着千种柔情，万般蜜意。","拉着「player」的手，使了一个媚眼，「player」心中顿时小鹿乱撞。","飞起一脚，踢得「player」转体三周半落地翻滚！","抡起手中双锤对准「player」的脑袋狠狠敲下，狞笑道：“你给我发呆去吧！","拍拍胸脯，对着「player」咆哮：“你小子有种上来跟我比划比划！","剑眉一轩，冷冷的瞥了「player」一眼，淡淡说道：“你，不是我的对手。","狠狠掴了「player」几记响亮的耳光，打得「player」眼冒金星。","望着「player」的背影，嘴角上扬发阴险的笑声：“嘿嘿嘿~","抱住「player」的大腿，一把鼻涕一把泪地说：“这位大侠，您行行好，帮帮俺吧！","对「player」怒道：“游历数十载，从未负了过如此厚颜之徒。","用手指着「player」的鼻子，一边笑一边骂道：“讨厌，你好坏啊！","摇摇头，叹气道：“完了，「player」发疯了……","对「player」说道：“恭喜！恭喜！","指着「player」赞叹道：“厉害了我的哥！"];
      
      private var m_content:MovieClip;
      
      private var m_init:Boolean;
      
      private var m_player:String;
      
      private var m_btnList:Array;
      
      private var m_channel:int;
      
      public function FunnyChatPanel()
      {
         super();
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:F_button = null;
         var _loc3_:F_label = null;
         var _loc2_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_TextEmoji_Chat_Mc") as MovieClip;
         this.addChild(m_content);
         m_btnList = [];
         _loc2_ = 0;
         while(_loc2_ < 20)
         {
            _loc1_ = new F_button(m_content["fla_btnEmoji_" + _loc2_]["fla_btn"]);
            _loc3_ = new F_label(m_content["fla_btnEmoji_" + _loc2_]["fla_txtTitle"] as TextField);
            _loc3_.text = BTN_TITLE[_loc2_];
            m_btnList.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function update(param1:String, param2:*) : void
      {
         var _loc3_:int = 0;
         m_init = true;
         m_player = param1;
         m_channel = param2;
         _loc3_ = 0;
         while(_loc3_ < this.m_btnList.length)
         {
            (this.m_btnList[_loc3_] as F_button).selected = false;
            _loc3_++;
         }
         Global.g_Stage.addEventListener("click",stageClickHandler);
      }
      
      private function stageClickHandler(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc3_:String = null;
         var _loc6_:PanelMessage = null;
         if(m_init && m_channel != 14)
         {
            m_init = false;
            return;
         }
         if(param1.target is SimpleButton && (param1.target as SimpleButton).parent.parent == m_content)
         {
            _loc4_ = (param1.target as SimpleButton).parent.name.toString();
            _loc2_ = _loc4_.split("_");
            _loc5_ = int(_loc2_[2]);
            _loc7_ = BTN_CHAT_TEXT[_loc5_];
            _loc8_ = StringUtil.replace(_loc7_,"player",m_player);
            _loc3_ = StringUtil.replace(_loc8_,"self",GameData.me.name);
            trace(_loc3_);
            if(m_channel == 14)
            {
               _loc6_ = ChatMessageControl.getInstance().getMessagePanel(m_player);
               if(_loc6_)
               {
                  _loc6_.sendEmojiTextChat(_loc3_);
               }
            }
            else
            {
               ChatControl.getInstance().onEnterSend(false,_loc3_);
            }
         }
         Global.g_Stage.removeEventListener("click",stageClickHandler);
         MainUIContorl.getInstance().mainUIView.hideFunnyPanel();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
      }
   }
}

