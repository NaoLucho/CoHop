<?php

namespace SiteBundle\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\Controller;
use Symfony\Component\HttpFoundation\Request;

class Sales_OutletsController extends Controller
{

  public function listAction(
    // $builderparams, // IF MAIN content
    Request $request)
  {
    $em = $this->getDoctrine()->getManager();

    $numpage = 1;
    $nbbypage = 50;

    $postedValues = $request->request->all();
    $postedFilters = array_keys($postedValues);
    dump($postedValues);
    $query = $request->query->all();
    if (isset($query['p'])) {
      $numpage = intval($query['p']);
    }
    // dump($pageContent);
    $filter_propertyEntity = null;
    $filter_property = [];
    $valueToFilter = [];

    foreach ($postedFilters as $filter) {
      if ($postedValues[$filter] !== "") {
        array_push($filter_property, $filter);
        array_push($valueToFilter, $postedValues[$filter]);
      }
    }

    $qb = $em->getRepository('SiteBundle:Sales_Outlets')->createQueryBuilder('entity');

    for ($i = 0; $i < count($filter_property); $i++) {
      $qb = $qb->andwhere('entity.' . $filter_property[$i] . ' LIKE :filtervalue' . $i);
      $qb = $qb->setParameter('filtervalue' . $i, '%' . $valueToFilter[$i] . '%');
    }

    $paginItem = new \Doctrine\ORM\Tools\Pagination\Paginator($qb);
    $totalItems = count($paginItem);

    $qb = $qb->addOrderBy('entity.city', "ASC");

    $qb->setFirstResult($nbbypage * ($numpage - 1)) // set the offset
      ->setMaxResults($nbbypage);
    $items = $qb->getQuery()->getResult();

    $pages = ceil($totalItems / $nbbypage);

    return $this->render('SiteBundle::list-sales-outlets.html.twig', array(
      'nb_total_items' => $totalItems,
      'items' => $items,
      'pages' => $pages,
      'nbbypage' => $nbbypage,
      'numpage' => $numpage,
      'request' => $request,
      'categorie' => $valueToFilter
    ));

    // IF MAIN content
    // $pageparams = array(
    //   'nb_total_items' => $totalItems,
    //   'items' => $items,
    //   'pages' => $pages,
    //   'nbbypage' => $nbbypage,
    //   'numpage' => $numpage,
    //   'categorie' => $valueToFilter
    // );
    // $pageparams = array_merge($pageparams, $builderparams);

    // return $this->render('SiteBundle::list-sales-outlets.html.twig', $pageparams);

  }

  // public function listRecentAction($title = "actu", $limit = 10)
  // {
  //   $em = $this->getDoctrine()->getManager();

  //   $listNews = $em->getRepository('SiteBundle:Article')
  //     ->findBy(
  //       ['isActive' => true],
  //       ['publishedAt' => 'DESC'],
  //       $limit
  //     );

  //   return $this->render('SiteBundle::lateral-list-news.html.twig', array(
  //     'listNews' => $listNews,
  //     'title' => $title
  //   ));
  // }
}
