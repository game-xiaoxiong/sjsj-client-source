package func.fashionRoom
{
   import cfg.Global;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import func.fashionRoom.extendFashionBag.ExtendFashionBagControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   
   public class FashionRoomControl
   {
      
      private static var m_instance:FashionRoomControl;
      
      private var m_panel:FashionRoomPanel;
      
      public function FashionRoomControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : FashionRoomControl
      {
         if(!m_instance)
         {
            m_instance = new FashionRoomControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FashionRoomPanel();
         }
         if(!m_panel.isPopUp)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.FashionRoom]));
            m_panel.show();
            ExtendFashionBagControl.getInstance().refresh();
            FashionDataControl.getInstance().initEquipArr();
            this.m_panel.refreshFashionShow();
         }
         else
         {
            m_panel.hide();
         }
         AutumnHarvestFruitSend.requestDrigtBottleData();
      }
      
      public function updateBottle(param1:Array) : void
      {
         if(m_panel)
         {
            m_panel.updateBottle(param1);
         }
      }
      
      public function moveFashionCell(param1:int) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.moveFashionCell(param1);
         }
      }
      
      public function getIsOpen() : Boolean
      {
         if(m_panel && m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function refreshFashionShow() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            this.m_panel.refreshFashionShow();
         }
      }
      
      public function initAllIcons(param1:Boolean) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.initAllIcons(param1);
         }
      }
      
      public function takeOffFit(param1:String) : void
      {
         m_panel.takeOffFit(param1);
      }
   }
}

