package func.orbment
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class StoneInfoItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textDescribe:F_label;
      
      private var m_attrItemVec:Vector.<OrbmentAttrItem>;
      
      public function StoneInfoItem(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_attrItemVec = new Vector.<OrbmentAttrItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_attrItemVec.push(new OrbmentAttrItem(m_content["fla_mcAttrItem" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
      }
      
      public function resetData(param1:OneOrbmentStone) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(!param1)
         {
            this.m_content.visible = false;
         }
         else
         {
            this.m_content.visible = true;
            this.m_textDescribe.text = param1.describe;
            _loc3_ = 0;
            _loc4_ = 1;
            while(_loc4_ < 8)
            {
               _loc2_ = param1.getAttrByColor(_loc4_);
               if(_loc2_ > 0)
               {
                  m_attrItemVec[_loc3_].setData(_loc4_,_loc2_);
                  m_attrItemVec[_loc3_].visible = true;
                  _loc3_++;
               }
               _loc4_++;
            }
            _loc3_;
            while(_loc3_ < 7)
            {
               m_attrItemVec[_loc3_].visible = false;
               _loc3_++;
            }
         }
      }
   }
}

