package ui.godcatch
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class GodCatchInstruction extends F_window
   {
      
      private const ALL_PAGE:int = 4;
      
      private var m_mcInstructions:Vector.<MovieClip>;
      
      private var m_iIndex:int = 0;
      
      private var m_btnNext:F_button;
      
      public function GodCatchInstruction(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["WeaponGhostInstruction"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Instruction") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_mcInstructions = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcInstructions.push(m_mainView["fla_mcItem" + _loc1_]);
            m_mcInstructions[_loc1_].visible = false;
            _loc1_++;
         }
         m_btnNext = new F_button(m_mainView["fla_btnNext"]);
         m_btnNext.addEventListener("click",onNext);
      }
      
      private function updateData() : void
      {
         m_iIndex = 0;
         updateInstruction();
      }
      
      private function updateInstruction() : void
      {
         if(m_mcInstructions)
         {
            for each(var _loc1_:MovieClip in m_mcInstructions)
            {
               _loc1_.visible = false;
            }
            m_mcInstructions[m_iIndex].visible = true;
         }
      }
      
      private function onNext(param1:MouseEvent) : void
      {
         m_iIndex = m_iIndex + 1;
         if(m_iIndex >= 4)
         {
            this.hide();
            m_iIndex = 0;
         }
         updateInstruction();
      }
   }
}

