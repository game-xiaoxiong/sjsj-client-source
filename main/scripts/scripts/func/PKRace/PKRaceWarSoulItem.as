package func.PKRace
{
   import control.load.ResetBitmap;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import uiComponent.ProgressBar.F_expBar;
   import utils.ColorTool;
   
   public class PKRaceWarSoulItem
   {
      
      private var m_PrepareSoul:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_HpBar:F_expBar;
      
      private var m_QuickKey:MovieClip;
      
      private var m_Chosen:MovieClip;
      
      private var m_slotId:int;
      
      private var m_content:MovieClip;
      
      private var m_CoolDownShape:Shape;
      
      private var m_isCDFinished:Boolean;
      
      private var m_finishTime:int;
      
      private var m_cool:int;
      
      private var m_dead:MovieClip;
      
      public function PKRaceWarSoulItem(param1:MovieClip, param2:int, param3:Boolean = true)
      {
         super();
         m_slotId = param2;
         m_soulAvatar = new ResetBitmap();
         m_PrepareSoul = param1["fla_mcPrepareSoul"] as MovieClip;
         m_PrepareSoul.addChild(m_soulAvatar);
         m_dead = param1["fla_mcDead"] as MovieClip;
         m_content = param1;
      }
      
      public function setGrey(param1:Boolean) : void
      {
         if(param1)
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_content.filters = null;
         }
      }
      
      public function setSoul(param1:Array) : void
      {
         m_soulAvatar.getBitmapDataByStr(GameData.g_propList.getProp(param1[0]).icon);
         m_dead.visible = param1[1] == 0;
         if(param1[1] > 0)
         {
            m_soulAvatar.filters = null;
         }
         else
         {
            m_soulAvatar.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function setHP(param1:int) : void
      {
      }
   }
}

