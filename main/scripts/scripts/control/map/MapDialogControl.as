package control.map
{
   import cfg.staticCFG;
   import control.buff.BuffControl;
   import control.buff.client.focus.BuffLimitInstanceDialog;
   import data.GameData;
   import ui.PopUpControl;
   import ui.map.PanelMapDialog;
   
   public final class MapDialogControl
   {
      
      private static var mapDialogControl:MapDialogControl;
      
      private var m_panelMapDialog:PanelMapDialog;
      
      private var m_buffLimitInstanceDialog:BuffLimitInstanceDialog;
      
      public function MapDialogControl()
      {
         super();
         if(mapDialogControl)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : MapDialogControl
      {
         if(mapDialogControl == null)
         {
            mapDialogControl = new MapDialogControl();
         }
         return mapDialogControl;
      }
      
      private function init() : void
      {
         if(!this.m_panelMapDialog)
         {
            this.m_panelMapDialog = new PanelMapDialog();
            this.m_panelMapDialog.move(256,210);
         }
         this.m_buffLimitInstanceDialog = new BuffLimitInstanceDialog();
      }
      
      public function openMapdialog() : void
      {
         staticCFG.UI_MAPDIALOGPAN_IsOpen = true;
         if(!this.m_panelMapDialog.isPopUp)
         {
            PopUpControl.addPopUp(this.m_panelMapDialog);
         }
      }
      
      public function openWaitPan() : void
      {
         if(staticCFG.UI_MAPDIALOGPAN_IsOpen)
         {
            this.m_panelMapDialog.leaveTeamDes();
         }
      }
      
      public function closeMapdialog() : void
      {
         this.m_panelMapDialog.destroyWinPan();
         if(this.m_panelMapDialog.isPopUp)
         {
            PopUpControl.removePopUp(this.m_panelMapDialog);
         }
      }
      
      public function closeMapDialogBybtn() : void
      {
         if(this.m_panelMapDialog.isPopUp)
         {
            PopUpControl.removePopUp(this.m_panelMapDialog);
         }
      }
      
      public function closeCheckPanle() : void
      {
         this.m_panelMapDialog.destroyWinPan();
      }
      
      public function showMapDialogOne() : void
      {
         if(staticCFG.mapDailogShowType == 1)
         {
            this.showMapDialog();
         }
      }
      
      public function showMapDialogTwo() : void
      {
         if(staticCFG.mapDailogShowType == 2)
         {
            this.showMapDialog();
         }
      }
      
      public function showMapDialog() : void
      {
         this.openMapdialog();
         this.addBuffStopSence();
         this.m_panelMapDialog.updatePage(1,staticCFG.mapDailogItemID,staticCFG.mapdailogStateID);
      }
      
      private function addBuffStopSence() : void
      {
         BuffControl.getInstance().addClientBuff(this.m_buffLimitInstanceDialog,GameData.g_id);
         this.m_buffLimitInstanceDialog.stopScence();
      }
      
      public function removeBuffStopSence() : void
      {
         BuffControl.getInstance().removeBuff(GameData.g_id,this.m_buffLimitInstanceDialog.id);
      }
      
      public function onSpaceToNext() : void
      {
         this.m_panelMapDialog.onSpaceNextHand();
      }
   }
}

