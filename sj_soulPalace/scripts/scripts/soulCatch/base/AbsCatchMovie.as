package soulCatch.base
{
   import cfg.Global;
   import data.GameData;
   import data.soul.CatchData;
   import data.soul.SoulSlotXmlData;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import net.LearnSkillSend;
   import soulCatch.CatchSelect;
   import uiComponent.F_displayPlugin;
   import uiComponent.movieClip.F_soulFrame;
   
   public class AbsCatchMovie extends F_displayPlugin
   {
      
      protected var m_movie:MovieClip;
      
      protected var m_avatar:F_soulFrame;
      
      protected var m_wineIcon:Bitmap;
      
      protected var m_avatarContainer:DisplayObjectContainer;
      
      protected var m_wineHolder:DisplayObjectContainer;
      
      protected var m_data:CatchData;
      
      public function AbsCatchMovie(param1:MovieClip)
      {
         super(param1);
         this.m_movie = param1;
         this.initUI();
      }
      
      protected function initUI() : void
      {
         this.m_wineIcon = new Bitmap();
         this.m_wineIcon.x = -54;
         this.m_wineIcon.y = -54;
         this.m_avatar = new F_soulFrame(this.m_movie["fla_bmpModel"],false);
         this.m_wineHolder = this.m_movie["fla_mcWineHolder"];
         this.m_wineHolder.addChild(this.m_wineIcon);
      }
      
      public function update() : void
      {
         this.m_data = CatchSelect.m_soulSlotData;
         if(!this.m_data)
         {
            return;
         }
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(this.m_data.itemId);
         if(!_loc1_)
         {
            return;
         }
         this.m_wineIcon.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_CatchSoul_WineIcon" + LearnSkillSend.wineId.toString());
         this.m_avatar.resetSoul(this.m_data.itemId);
      }
      
      public function hide() : void
      {
         this.m_movie.gotoAndStop(1);
         this.m_movie.visible = false;
      }
      
      public function play() : void
      {
         this.m_movie.gotoAndPlay(1);
         this.m_movie.visible = true;
      }
   }
}

