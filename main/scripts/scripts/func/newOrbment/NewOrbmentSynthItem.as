package func.newOrbment
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OneOrbmentStone;
   import func.orbment.OneOrbmentSynth;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class NewOrbmentSynthItem
   {
      
      private var m_content:MovieClip;
      
      private var m_data:OneOrbmentSynth;
      
      private var m_txtName:F_label;
      
      private var m_mcPointItems:Vector.<NewOrbmentPointItem>;
      
      private var m_btnMake:F_button;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcType:MovieClip;
      
      public function NewOrbmentSynthItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_content.buttonMode = true;
         m_txtName = new F_label(m_content["fla_txtName"] as TextField);
         m_mcPointItems = new Vector.<NewOrbmentPointItem>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_mcPointItems.push(new NewOrbmentPointItem(m_content["fla_mcGainPoint" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnMake = new F_button(m_content["fla_btnMake"] as SimpleButton);
         m_mcSelect = m_content["fla_mcSelect"] as MovieClip;
         m_mcType = m_content["fla_mcType"] as MovieClip;
         m_mcType.stop();
      }
      
      public function resetData(param1:OneOrbmentSynth = null) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         m_data = param1;
         if(m_data == null)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         if(NewOrbmentControl.getInstance().panelData.synthSelected == m_data.id)
         {
            this.select = true;
         }
         else
         {
            this.select = false;
         }
         var _loc2_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(m_data.stone[0].id);
         var _loc8_:PropBaseData = GameData.g_propList.getProp(_loc2_.id);
         m_txtName.text = _loc8_.name;
         var _loc4_:int = _loc2_.color;
         if(_loc2_.secondColor > 0)
         {
            _loc4_ = _loc2_.secondColor;
         }
         m_mcType.gotoAndStop(_loc4_);
         var _loc7_:int = int(m_mcPointItems.length);
         _loc6_ = 0;
         while(_loc6_ < _loc7_)
         {
            _loc5_ = _loc2_.getAttrObjectByIndex(_loc6_);
            m_mcPointItems[_loc6_].type = _loc5_.color;
            m_mcPointItems[_loc6_].count = _loc5_.count;
            if(_loc5_.count > 0)
            {
               _loc3_++;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            m_mcPointItems[_loc6_].x = (_loc7_ - _loc6_) * 56 + 130;
            _loc6_++;
         }
      }
      
      public function set select(param1:Boolean) : void
      {
         var _loc2_:OneOrbmentStone = null;
         m_btnMake.visible = param1;
         m_mcSelect.visible = param1;
         if(param1)
         {
            _loc2_ = OrbmentConfig.getInstance().getStoneById(m_data.stone[0].id);
            NewOrbmentControl.getInstance().panelData.description = _loc2_.describe;
         }
      }
      
      public function addAllListener() : void
      {
         m_btnMake.addEventListener("click",onMake);
         m_content.addEventListener("mouseOver",onOverPanel);
      }
      
      public function removeAllListener() : void
      {
         m_btnMake.removeEventListener("click",onMake);
         m_content.removeEventListener("mouseOver",onOverPanel);
      }
      
      private function onOverPanel(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().chooseItem(14,m_data.id);
      }
      
      private function onMake(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         NewOrbmentControl.getInstance().openSynthPanel(m_data.stone[0].id);
         OrbmentModule.getInstance().orbmentUseWay = 1;
      }
   }
}

