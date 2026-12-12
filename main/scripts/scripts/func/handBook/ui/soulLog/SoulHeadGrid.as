package func.handBook.ui.soulLog
{
   import cfg.Global;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import func.handBook.SoulSectGuideControl;
   
   public class SoulHeadGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_soulId:int;
      
      private var m_selected:Boolean;
      
      public function SoulHeadGrid(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         this.m_mcBackGround = this.m_content["fla_mcGridBackGround"];
         this.m_mcBackGround.gotoAndStop(1);
         this.m_mcAvatarHolder = this.m_content["fla_mcAvatarHolder"] as MovieClip;
         m_soulAvatar = new ResetBitmap();
         this.m_mcAvatarHolder.addChild(this.m_soulAvatar);
         this.m_content.buttonMode = true;
         this.m_content.addEventListener("click",mouseClick);
         this.m_content.addEventListener("mouseOver",mouseOver);
         this.m_content.addEventListener("mouseOut",mouseOut);
         Global.g_LocalEvents.addEventListener("SELECT_SOUL_HEAD_GRID_UPDATE",selectGridUpdate);
      }
      
      private function selectGridUpdate(param1:LocalEvent) : void
      {
         if(this.m_soulId > 0)
         {
            this.setSelectStatus();
         }
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         if(this.m_soulId > 0 && !this.m_selected)
         {
            HandBookModule.getInstance().setSelectSoul(this.m_soulId);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SELECT_SOUL_HEAD_GRID_UPDATE"));
         }
         if(SoulSectGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         if(this.m_soulId > 0 && !this.m_selected)
         {
            this.m_mcBackGround.gotoAndStop(2);
         }
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         if(this.m_soulId > 0 && !this.m_selected)
         {
            this.m_mcBackGround.gotoAndStop(1);
         }
      }
      
      private function setSelectStatus() : void
      {
         var _loc1_:int = HandBookModule.getInstance().getSelectSoul();
         if(_loc1_ == this.m_soulId)
         {
            m_selected = true;
            this.m_mcBackGround.gotoAndStop(2);
         }
         else
         {
            m_selected = false;
            this.m_mcBackGround.gotoAndStop(1);
         }
      }
      
      public function resetData(param1:int) : void
      {
         var _loc2_:SoulAvatarData = null;
         m_soulId = param1;
         if(param1)
         {
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
            if(_loc2_)
            {
               m_soulAvatar.getBitmapDataByStr(_loc2_.smallCircleBattleAvatar,15);
            }
            this.setSelectStatus();
         }
         this.m_content.visible = param1;
      }
   }
}

