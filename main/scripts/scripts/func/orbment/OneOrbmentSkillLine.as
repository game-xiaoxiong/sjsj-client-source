package func.orbment
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class OneOrbmentSkillLine
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_mcLineColor:MovieClip;
      
      private var m_textVec:Vector.<F_label>;
      
      private var m_mcMask:MovieClip;
      
      public function OneOrbmentSkillLine(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_id = param2;
         this.initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_textVec = new Vector.<F_label>();
         m_mcLineColor = m_content["fla_mcLineColor"] as MovieClip;
         m_mcLineColor.gotoAndStop(this.m_id);
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_mcMask.mouseEnabled = false;
         m_mcMask.mouseChildren = false;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            this.m_textVec.push(new F_label(this.m_content["fla_textAttr" + (_loc1_ + 1)] as TextField));
            _loc1_++;
         }
      }
      
      public function resetData(param1:Array, param2:Boolean, param3:OneOrbmentStone = null, param4:OneOrbmentStone = null) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         if(!param1)
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         _loc8_ = 0;
         while(_loc8_ < 7)
         {
            _loc5_ = 0;
            _loc7_ = 0;
            if(param3)
            {
               _loc5_ = param3.getAttrByColor(_loc8_ + 1);
            }
            if(param4)
            {
               _loc7_ = param4.getAttrByColor(_loc8_ + 1);
            }
            else
            {
               _loc7_ = _loc5_;
            }
            _loc6_ = _loc7_ - _loc5_;
            if(_loc6_ == 0)
            {
               this.m_textVec[_loc8_].htmlText = "<font color = \'#ffff00\'>" + int(param1[_loc8_ + 1]).toString() + "</font>";
            }
            else if(_loc6_ > 0)
            {
               this.m_textVec[_loc8_].htmlText = "<font color = \'#33ff00\'>" + (int(param1[_loc8_ + 1]) + _loc6_) + "</font>";
            }
            else if(_loc6_ < 0)
            {
               this.m_textVec[_loc8_].htmlText = "<font color = \'#ff0000\'>" + (int(param1[_loc8_ + 1]) + _loc6_) + "</font>";
            }
            _loc8_++;
         }
         if(param2)
         {
            this.m_mcMask.visible = false;
         }
         else
         {
            this.m_mcMask.visible = true;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

