package ui.profile
{
   import Loading.LoadingConf;
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import func.emojiSystem.EmojiSystemControl;
   import func.emojiSystem.EmojiSystemSend;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   
   public class EmojiPanel extends Sprite
   {
      
      private var m_content:MovieClip;
      
      private var m_emojiVec:Vector.<F_absGrid>;
      
      public function EmojiPanel()
      {
         super();
         init();
      }
      
      private function onMouseClick(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         switch(param1.target.name)
         {
            case "fla_btnEmoji_1":
               _loc2_ = 1;
               break;
            case "fla_btnEmoji_2":
               _loc2_ = 2;
               break;
            case "fla_btnEmoji_3":
               _loc2_ = 3;
               break;
            case "fla_btnEmoji_4":
               _loc2_ = 4;
         }
         _loc3_ = EmojiSystemControl.getInstance().getEmojiMovieId(_loc2_);
         if(_loc3_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("未设置表情");
            return;
         }
         EmojiSystemSend.requestUseEmoji(_loc2_);
      }
      
      private function init() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_EmojiPanel_MC") as MovieClip;
         this.addChild(m_content);
         m_emojiVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ < 5)
         {
            _loc1_ = m_content["fla_mcEmoji_" + _loc2_]["fla_btnEmoji_" + _loc2_] as SimpleButton;
            _loc3_ = new F_absGrid(_loc2_,m_content["fla_mcEmoji_" + _loc2_]);
            m_emojiVec.push(_loc3_);
            if(LoadingConf.g_isMobile)
            {
               _loc1_.addEventListener("touchTap",onMouseClick);
            }
            else
            {
               _loc1_.addEventListener("click",onMouseClick);
            }
            _loc2_++;
         }
      }
      
      public function setEmojiList() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.m_emojiVec.length)
         {
            (m_emojiVec[_loc1_] as F_absGrid).addOrUpdateIconByPropId(EmojiSystemControl.getInstance().getEmojiItemByIndex(_loc1_ + 1));
            _loc1_++;
         }
      }
   }
}

