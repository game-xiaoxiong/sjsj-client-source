package func.newOrbment.StoneShow
{
   import data.GameData;
   import data.propData.PropBaseData;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.OrbmentModule;
   import newFunc.deityWeapon.DeityWeaponSend;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class NewOrbmentOneStone
   {
      
      private var m_content:MovieClip;
      
      private var m_textStoneName:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_currentItemId:int;
      
      private var m_mcMask:MovieClip;
      
      private var m_textNum:F_label;
      
      private var m_eventHandler:EventDispatcher;
      
      private var m_mcIsInlay:MovieClip;
      
      private var m_canInlay:Boolean = false;
      
      public function NewOrbmentOneStone(param1:MovieClip, param2:EventDispatcher)
      {
         super();
         m_content = param1;
         initName();
         m_eventHandler = param2;
      }
      
      private function initName() : void
      {
         m_textStoneName = new F_label(m_content["fla_textStoneName"] as TextField);
         m_grid = new F_absGrid(0,m_content["fla_mcStoneGrid"] as MovieClip);
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_mcMask.mouseEnabled = false;
         m_textNum = new F_label(m_content["fla_textNum"] as TextField);
         m_mcIsInlay = m_content["fla_mcIsInlay"] as MovieClip;
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_content.addEventListener("click",onClick);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(!NewOrbmentControl.getInstance().isWeaponInlay)
         {
            m_eventHandler.dispatchEvent(new ParameterEvent("SELECT_STONE",this.m_currentItemId));
            if(m_canInlay)
            {
               NewOrbmentControl.getInstance().setTobeChange(NewOrbmentControl.getInstance().panelData.selectedOrbmentSlot,this.m_currentItemId);
            }
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(m_canInlay && !NewOrbmentControl.getInstance().isWeaponInlay)
         {
            NewOrbmentControl.getInstance().setTobeChange(NewOrbmentControl.getInstance().panelData.selectedOrbmentSlot,0);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(!NewOrbmentControl.getInstance().isWeaponInlay)
         {
            NewOrbmentControl.getInstance().inlayItem(this.m_currentItemId);
         }
         else
         {
            doInlay();
         }
      }
      
      public function doInlay() : void
      {
         DeityWeaponSend.sendHoleInlay(this.m_currentItemId);
      }
      
      public function resetData(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBaseData = null;
         m_currentItemId = param1;
         if(param1 != 0)
         {
            _loc3_ = OrbmentModule.getInstance().getItemNum(param1);
            _loc2_ = GameData.g_propList.getProp(param1);
            if(_loc2_)
            {
               m_textNum.text = _loc3_.toString();
               m_grid.addOrUpdateIcon(_loc2_);
               m_textStoneName.text = _loc2_.name;
            }
            else
            {
               m_textStoneName.text = "";
               m_textNum.text = "";
               m_grid.addOrUpdateIcon(null);
            }
         }
         else
         {
            m_textStoneName.text = "";
            m_textNum.text = "";
            m_grid.addOrUpdateIcon(null);
         }
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         if(this.m_currentItemId != 0)
         {
            _loc1_ = 0;
            if(!NewOrbmentControl.getInstance().isWeaponInlay)
            {
               _loc1_ = OrbmentModule.getInstance().checkCanInlayForAll(this.m_currentItemId,NewOrbmentControl.getInstance().panelData.slotId,NewOrbmentControl.getInstance().panelData.selectedOrbmentSlot % 10);
            }
            if(_loc1_ == 8)
            {
               m_mcIsInlay.visible = true;
               this.m_mcMask.visible = false;
               m_content.buttonMode = false;
               m_canInlay = false;
            }
            else if(_loc1_ == 0)
            {
               this.m_mcMask.visible = false;
               m_mcIsInlay.visible = false;
               m_content.buttonMode = true;
               m_canInlay = true;
            }
            else
            {
               this.m_mcMask.visible = true;
               m_mcIsInlay.visible = false;
               m_content.buttonMode = false;
               m_canInlay = false;
            }
         }
         else
         {
            this.m_mcMask.visible = true;
            m_mcIsInlay.visible = false;
            m_content.buttonMode = false;
            m_canInlay = false;
         }
      }
   }
}

