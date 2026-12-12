package ui.pkkingevaluate
{
   import control.data.PKKingDanData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import uiComponent.window.WindowPage;
   
   public class PKKingEvaluateWinning extends WindowPage
   {
      
      private var m_vecGrop:Vector.<PKKingEvaluateWinningGroup>;
      
      public function PKKingEvaluateWinning(param1:MovieClip, param2:int, param3:DisplayObjectContainer = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         m_vecGrop = new Vector.<PKKingEvaluateWinningGroup>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecGrop.push(new PKKingEvaluateWinningGroup(m_content["fla_mcItem" + _loc1_],_loc1_ + 1));
            _loc2_ = PKKingDanData.instance.getDanInfo("Winning",_loc1_ + 1);
            if(_loc2_ != "")
            {
               _loc3_ = _loc2_.split(/,/);
               m_vecGrop[_loc1_].update(_loc3_);
            }
            _loc1_++;
         }
      }
   }
}

