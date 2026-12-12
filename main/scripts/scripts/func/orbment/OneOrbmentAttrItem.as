package func.orbment
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class OneOrbmentAttrItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textAttr:F_label;
      
      private var m_textExtend:F_label;
      
      private var m_id:int;
      
      public function OneOrbmentAttrItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_id = param2;
         initName();
      }
      
      private function initName() : void
      {
         this.m_textAttr = new F_label(this.m_content["fla_textAttr"] as TextField);
         this.m_textExtend = new F_label(this.m_content["fla_textExtend"] as TextField);
      }
      
      public function setAttrText(param1:int) : void
      {
         this.m_textAttr.text = param1.toString();
      }
      
      public function refreshExchangeInfo() : void
      {
         var _loc1_:OneOrbmentSynth = null;
         var _loc2_:OneOrbmentStone = null;
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:OneOrbmentStone = null;
         var _loc6_:OneOrbmentStone = null;
         var _loc5_:int = 0;
         this.m_textExtend.htmlText = "";
         if(OrbmentModule.getInstance().panelData.synthSelected != 0)
         {
            _loc1_ = OrbmentConfig.getInstance().getOrbmentSynthById(OrbmentModule.getInstance().panelData.synthSelected);
            _loc2_ = OrbmentConfig.getInstance().getStoneById(_loc1_.stone[0].id);
            if(_loc2_)
            {
               _loc7_ = _loc2_.getAttrAdd(this.m_id);
               if(_loc7_ > 0)
               {
                  this.m_textExtend.htmlText = "<font color=\'#00ff00\'>(+" + _loc7_ + ")</font>";
               }
            }
         }
         else if(OrbmentModule.getInstance().panelData.inlaySelected != 0 && OrbmentModule.getInstance().selectedSlot != 0)
         {
            _loc4_ = OrbmentModule.getInstance().currentSelectedSlotObj;
            if(!_loc4_ || _loc4_.itemId == OrbmentModule.getInstance().panelData.inlaySelected)
            {
               return;
            }
            if(OrbmentModule.getInstance().panelData.inlaySelected != -1)
            {
               _loc6_ = OrbmentConfig.getInstance().getStoneById(OrbmentModule.getInstance().panelData.inlaySelected);
               if(_loc6_)
               {
                  _loc5_ = _loc6_.getAttrAdd(this.m_id);
                  _loc3_ = OrbmentConfig.getInstance().getStoneById(_loc4_.item);
                  if(_loc3_)
                  {
                     _loc5_ -= _loc3_.getAttrAdd(this.m_id);
                  }
               }
            }
            else
            {
               _loc3_ = OrbmentConfig.getInstance().getStoneById(_loc4_.itemId);
               if(_loc3_)
               {
                  _loc5_ -= _loc3_.getAttrAdd(this.m_id);
               }
            }
            if(_loc5_ > 0)
            {
               this.m_textExtend.htmlText = "<font color=\'#00ff00\'>(+" + _loc5_ + ")</font>";
            }
            else if(_loc5_ < 0)
            {
               this.m_textExtend.htmlText = "<font color=\'#ff0000\'>(" + _loc5_ + ")</font>";
            }
         }
      }
   }
}

