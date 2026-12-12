package uiComponent.group
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   
   public class F_goodsGroup extends F_displayPlugin
   {
      
      private var m_group:MovieClip;
      
      private var m_list:Vector.<F_absGrid>;
      
      public function F_goodsGroup(param1:MovieClip)
      {
         super(param1);
         this.m_group = param1;
         this.iniUI();
      }
      
      private function iniUI() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 1;
         this.m_list = new Vector.<F_absGrid>();
         while(true)
         {
            _loc1_ = "fla_mcItemSlot" + _loc2_.toString();
            if(!Boolean(this.m_group[_loc1_]))
            {
               break;
            }
            this.m_list.push(new F_absGrid(_loc2_,this.m_group[_loc1_]));
            _loc2_++;
         }
      }
      
      public function update(param1:Array) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_list.length)
         {
            if(_loc2_ < param1.length)
            {
               _loc3_ = GameData.g_propList.getProp(param1[_loc2_]);
               this.m_list[_loc2_].addOrUpdateIcon(_loc3_);
            }
            else
            {
               this.m_list[_loc2_].addOrUpdateIcon(null);
            }
            _loc2_++;
         }
      }
   }
}

