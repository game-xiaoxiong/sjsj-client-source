package func.explore.ui
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   
   public class AvatarUI
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_resetBitmapData:ResetBitmap = new ResetBitmap();
      
      private var m_prop:PropBaseData;
      
      private var m_soulId:int = 0;
      
      public function AvatarUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_content.buttonMode = true;
         m_mcAvatar = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_mcAvatar.addChild(m_resetBitmapData);
         m_content.addEventListener("click",onAvatarClick);
      }
      
      protected function onAvatarClick(param1:MouseEvent) : void
      {
         chooseSoul();
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function set soulId(param1:int) : void
      {
         m_soulId = param1;
         if(m_soulId == 0)
         {
            m_resetBitmapData.bitmapData = null;
         }
         else
         {
            m_resetBitmapData.getBitmapDataByStr(DataSoulAvatarControl.getInstance().getBattleAvatar(m_soulId));
         }
      }
      
      public function clearAvatar() : void
      {
         soulId = 0;
      }
      
      private function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      public function chooseSoul() : void
      {
         var _loc1_:Array = GameData.g_goodsList.getAllSoulItems();
         this.openChooseSoulPanel();
         ChooseSoulPanel.getInstance().resetData(_loc1_,"");
         openChooseSoulPanel();
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         soulId = param1.itemId;
         ChooseSoulPanel.getInstance().hide();
      }
   }
}

