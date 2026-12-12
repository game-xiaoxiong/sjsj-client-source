package func.newOrbment.Synth
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentPointItem;
   import func.orbment.OneOrbmentStone;
   import func.orbment.OrbmentConfig;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class NewOrbmentStoneInfo
   {
      
      private var m_content:MovieClip;
      
      private var m_num:int;
      
      private var m_name:F_label;
      
      private var m_item:F_absGrid;
      
      private var m_pointItems:Vector.<NewOrbmentPointItem>;
      
      public function NewOrbmentStoneInfo(param1:MovieClip, param2:int = 0)
      {
         super();
         m_content = param1;
         m_num = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_name = new F_label(m_content["fla_txtName"] as TextField);
         m_item = new F_absGrid(m_num,m_content["fla_mcItem"] as MovieClip);
         m_pointItems = new Vector.<NewOrbmentPointItem>();
         _loc1_ = 1;
         while(_loc1_ <= m_num)
         {
            m_pointItems.push(new NewOrbmentPointItem(m_content["fla_mcPoint" + _loc1_] as MovieClip));
            _loc1_++;
         }
      }
      
      public function resetData(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:PropBaseData = GameData.g_propList.getProp(param1);
         var _loc2_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(param1);
         if(_loc6_ && _loc2_)
         {
            m_item.addOrUpdateIcon(_loc6_);
            m_name.text = _loc6_.name;
            _loc4_ = 0;
            _loc5_ = 1;
            while(_loc5_ <= 14)
            {
               _loc3_ = _loc2_.getAttrByColor(_loc5_);
               if(_loc3_ > 0 && _loc4_ < m_num)
               {
                  m_pointItems[_loc4_].visible = true;
                  m_pointItems[_loc4_++].setTypeAndCount(_loc5_,_loc3_);
               }
               if(_loc4_ >= m_num)
               {
                  break;
               }
               _loc5_++;
            }
            _loc5_ = _loc4_;
            while(_loc5_ < m_num)
            {
               m_pointItems[_loc5_].visible = false;
               _loc5_++;
            }
         }
         else
         {
            m_item.addOrUpdateIcon(null);
            m_name.text = "";
            _loc5_ = 0;
            while(_loc5_ < m_num)
            {
               m_pointItems[_loc5_].visible = false;
               _loc5_++;
            }
         }
      }
   }
}

