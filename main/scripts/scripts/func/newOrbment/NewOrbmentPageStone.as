package func.newOrbment
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import func.orbment.OrbmentModule;
   import uiComponent.text.F_label;
   
   public class NewOrbmentPageStone
   {
      
      private var m_content:MovieClip;
      
      private var m_viewSynth:NewOrbmentSynth;
      
      private var m_viewUpgrade:NewOrbmentUpgrade;
      
      private var m_sepithNum:Vector.<F_label>;
      
      private var m_btnBuyOrbment:SimpleButton;
      
      private var m_txtDescription:F_label;
      
      public function NewOrbmentPageStone(param1:MovieClip)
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
         m_viewSynth = new NewOrbmentSynth(m_content["fla_mcStoneSyn"] as MovieClip);
         m_viewUpgrade = new NewOrbmentUpgrade(m_content["fla_mcStoneUpg"] as MovieClip);
         m_txtDescription = new F_label(m_content["fla_txtDescription"] as TextField);
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(NewOrbmentControl.getInstance().panelData.currentShowType != 2)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         switch(param1 - 13)
         {
            case 0:
               m_viewUpgrade.refresh();
               refreshDescription();
               break;
            case 1:
               m_viewSynth.refresh();
               refreshDescription();
               break;
            case 4:
               refreshSepith();
               break;
            default:
               refreshDescription();
               refreshSepith();
               m_viewSynth.refresh();
               m_viewUpgrade.refresh();
         }
      }
      
      public function refreshDescription() : void
      {
         m_txtDescription.text = NewOrbmentControl.getInstance().panelData.description;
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
         m_viewSynth.addAllEventListener();
         m_viewUpgrade.addAllEventListener();
         m_btnBuyOrbment.addEventListener("click",onBuyOrbment);
      }
      
      public function removeAllEventListener() : void
      {
         m_viewSynth.removeAllEventListener();
         m_viewUpgrade.removeAllEventListener();
         m_btnBuyOrbment.removeEventListener("click",onBuyOrbment);
      }
      
      private function onBuyOrbment(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

