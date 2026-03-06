<?php
namespace SiteBundle\Controller;

use SiteBundle\Entity\Comment;
// use Doctrine\Common\Collections\Criteria;
// use Doctrine\Common\Collections\Expr\Expression;
// use DoctrineExtensions\Query\Mysql;

use Symfony\Bundle\FrameworkBundle\Controller\Controller;
use Symfony\Component\HttpFoundation\Request;
// use Symfony\Component\HttpFoundation\RedirectResponse;

// use Builder\FormBundle\Manager\Form\FormBuilder; //FORM BUILDER

use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\Extension\Core\Type\TextareaType;
use Symfony\Component\Form\Extension\Core\Type\SubmitType;

class BeerController extends Controller
{

    public function showAction($builderparams, Request $request, $id)
    {
        //id can be int => product.id and can be string => product.name
        //dump($request);
        $em = $this->getDoctrine()->getManager();
        // $user = $this->getUser();
        //$date = date("Y-m-d");
        
        $beer = null;
        if(is_numeric($id)){
            $beer = $em->getRepository('SiteBundle:Product')->findOneBy(['id' => $id]);
        } else {
            $beer = $em->getRepository('SiteBundle:Product')->findOneBy(['name' => $id]);
        }

        $pageparams = array(
            'beer' => $beer,
        );
        $pageparams = array_merge($pageparams, $builderparams);

        return $this->render('SiteBundle::show-beer.html.twig', $pageparams);
    }

    public function listAction(Request $request, $pageContent)
    {
        $em = $this->getDoctrine()->getManager();

        $numpage = 1;
        $nbbypage = 10;
        
        // $postedValues = $request->request->all();
        $query = $request->query->all();
        if (isset($query['p'])) {
            $numpage = intval($query['p']);
        }

        $filter_propertyEntity = null;
        $filter_property = "";
        $valueToFilter = "";

        if (strpos($pageContent->getPosition(), '#') !== false) { //filter or specific param exists
            // position #filterProperty.prop=valueToFilter
            $pageinfos = explode('#', $pageContent->getPosition());
            if (count($pageinfos) > 1) {

                foreach (explode(';', $pageinfos[1]) as $param) {
                    if (strpos($param, 'nbbypage') !== false) {
                        $paraminfos = explode('=', $param);
                        if (count($paraminfos) > 1) {
                            $nbbypage = $paraminfos[1];
                        }
                    } else {
                        //filter exists
                        $filterinfos = explode('=', $param);
                        $filter_property = $filterinfos[0];
                        $filter_propertyinfos = explode('.', $filter_property);
                        if (count($filter_propertyinfos) > 1) {
                            // $filter_property = propertyEntity.property
                            $filter_propertyEntity = $filter_propertyinfos[0];
                            $filter_property = $filter_propertyinfos[1];
                        }
                        $valueToFilter = $filterinfos[1];
                    }
                }

            }
        }

        // $orderProp = 'publishedAt';
        $orderBy = "DESC";
        if($valueToFilter == "CATEGORY-NAME")
        {
            $orderBy = "ASC";
        }
        

        
        $qb = $em->getRepository('SiteBundle:Product')->createQueryBuilder('entity');
        if (isset($filter_propertyEntity)) {
            //dump($filter_propertyEntity);
            $qb = $qb->leftJoin('entity.' . $filter_propertyEntity, 'entityJoined');
            $qb = $qb->where('entityJoined.' . $filter_property . ' = :filtervalue');
            //dump($filter_property);
        } elseif ($filter_property !== "") {
            dump($filter_property);
            $qb = $qb->where('entity.' . $filter_property . ' = :filtervalue');
        }
        if ($filter_property !== "" && $valueToFilter !== "") {
            $qb = $qb->setParameter('filtervalue', $valueToFilter);
            dump($valueToFilter);
        }
        // $qb = $qb->andwhere('entity.isActive = true');


        // $qb = $qb->addOrderBy('entity.'.$orderProp, $orderBy);

        

        $paginProduct = new \Doctrine\ORM\Tools\Pagination\Paginator($qb);
        $totalItems = count($paginProduct);

        $qb->setFirstResult($nbbypage * ($numpage - 1)) // set the offset
            ->setMaxResults($nbbypage);
        $items = $qb->getQuery()->getResult();
        dump($items);


        $pages = ceil($totalItems / $nbbypage);
        

        return $this->render('SiteBundle::list-beer-min.html.twig', array(
            'nb_total_items' => $totalItems,
            'items' => $items,
            'pages' => $pages,
            'nbbypage' => $nbbypage,
            'numpage' => $numpage,
            'request' => $request,
            'categorie' => $valueToFilter
        ));
    }

}