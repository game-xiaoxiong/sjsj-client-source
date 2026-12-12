package ui.conquer
{
   import cfg.Global;
   import control.conquer.ConquerControl;
   import control.load.ResetBitmap;
   import data.conquer.OneConquerPass;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class ConquerSoulMotionlessItem extends Sprite
   {
      
      private var m_content:MovieClip;
      
      private var m_mcFilteredHolder:MovieClip;
      
      private var m_mcUnFilteredHolder:MovieClip;
      
      private var m_killed:MovieClip;
      
      private var m_gray:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_state:int;
      
      private var m_headBitmap:ResetBitmap;
      
      public function ConquerSoulMotionlessItem()
      {
         super();
         init();
      }
      
      public function init() : void
      {
         m_state = 0;
         m_killed = Global.g_ResourcesManager.getResForDisObj("FlaConquerSoulItemKilled") as MovieClip;
         m_gray = Global.g_ResourcesManager.getResForDisObj("FlaConquerSoulItemGray") as MovieClip;
         m_normal = Global.g_ResourcesManager.getResForDisObj("FlaConquerSoulItemNormal") as MovieClip;
         var _loc1_:OneConquerPass = ConquerControl.getInstance().config.getOneConquerPassBYidAndType(1,ConquerControl.m_type);
         if(_loc1_ != null)
         {
            this.setSoulHead(_loc1_.bossImage);
         }
      }
      
      public function set state(param1:int) : void
      {
         if(this.m_state == param1)
         {
            return;
         }
         this.m_state = param1;
         if(this.m_state == 0)
         {
            return;
         }
         if(this.m_content && this.m_content.parent)
         {
            this.m_content.parent.removeChild(this.m_content);
         }
         switch(m_state - 1)
         {
            case 0:
               this.m_content = this.m_normal;
               break;
            case 1:
               this.m_content = this.m_gray;
               break;
            case 2:
               this.m_content = this.m_killed;
         }
         this.addChild(this.m_content);
         m_mcFilteredHolder = m_content["fla_mcFilteredHolder"] as MovieClip;
         m_mcUnFilteredHolder = m_content["fla_mcFilteredHolder"]["fla_mcUnFilteredHolder"] as MovieClip;
         if(this.m_headBitmap)
         {
            if(m_headBitmap.parent)
            {
               m_headBitmap.parent.removeChild(m_headBitmap);
            }
            this.m_mcUnFilteredHolder.addChild(m_headBitmap);
         }
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
      
      public function setSoulHead(param1:String) : void
      {
         if(m_headBitmap && m_headBitmap.parent)
         {
            m_headBitmap.parent.removeChild(m_headBitmap);
         }
         m_headBitmap = new ResetBitmap(param1,15);
         if(this.m_mcUnFilteredHolder)
         {
            this.m_mcUnFilteredHolder.addChild(m_headBitmap);
         }
      }
   }
}

