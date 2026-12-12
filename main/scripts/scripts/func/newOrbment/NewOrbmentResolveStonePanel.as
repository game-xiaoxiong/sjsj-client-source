package func.newOrbment
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import func.orbment.OrbmentModule;
   import uiComponent.text.F_label;
   
   public class NewOrbmentResolveStonePanel
   {
      
      private var m_content:MovieClip;
      
      private var m_resolvePanel:NewOrbmentResolvePanel;
      
      private var m_resolveItemPanel:NewOrbmentResolveItemPanel;
      
      private var m_sepithNum:Vector.<F_label>;
      
      private var m_btnBuyOrbment:SimpleButton;
      
      public function NewOrbmentResolveStonePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_sepithNum = new Vector.<F_label>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_sepithNum.push(new F_label(m_content["fla_textSepithNum" + _loc1_] as TextField));
            _loc1_++;
         }
         m_btnBuyOrbment = m_content["fla_btnBuyOrbment"] as SimpleButton;
         m_resolvePanel = new NewOrbmentResolvePanel(m_content["fla_resolveStone"] as MovieClip);
         m_resolveItemPanel = new NewOrbmentResolveItemPanel(m_content["fla_resolveItem"] as MovieClip);
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(NewOrbmentControl.getInstance().panelData.currentShowType != 3)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         refreshSepith();
         m_resolvePanel.refresh();
         m_resolveItemPanel.refresh();
      }
      
      public function refreshSepith() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_sepithNum[_loc1_ - 1].text = OrbmentModule.getInstance().getItemNum(_loc1_ * 1000).toString();
            _loc1_++;
         }
      }
      
      public function addAllEventListener() : void
      {
         m_resolvePanel.addAllEventListener();
         m_resolveItemPanel.addAllEventListener();
         m_btnBuyOrbment.addEventListener("click",onBuyOrbment);
      }
      
      public function removeAllEventListener() : void
      {
         m_resolvePanel.removeAllEventListener();
         m_resolveItemPanel.removeAllEventListener();
         m_btnBuyOrbment.removeEventListener("click",onBuyOrbment);
      }
      
      private function onBuyOrbment(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
      
      public function setResolveDate(param1:int = 0) : void
      {
         m_resolveItemPanel.resetData(param1);
      }
      
      public function cleanResolve() : void
      {
         m_resolveItemPanel.cleanResolve();
      }
   }
}

